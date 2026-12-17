-- =====================================================================
-- MEU CANTINHO — banco de dados com NÍVEIS DE ACESSO e CONVITES
-- Rode UMA vez: Supabase > SQL Editor > New query > cole tudo > Run.
--
-- ANTES DE RODAR: na linha marcada com  <<< TROQUE  coloque o SEU e-mail
-- pessoal (o que você vai usar para ser a super admin).
-- Faça essa troca só aqui, dentro do Supabase. NÃO salve seu e-mail neste
-- arquivo do GitHub.
-- =====================================================================

create extension if not exists pgcrypto;

-- ---------------------------------------------------------------------
-- 1) Dados de cada pessoa (gastos, notas, saúde...). Cada linha é de UMA pessoa.
-- ---------------------------------------------------------------------
create table if not exists public.cantinho (
  user_id    uuid        not null default auth.uid() references auth.users(id) on delete cascade,
  k          text        not null,
  v          jsonb,
  updated_at timestamptz not null default now(),
  primary key (user_id, k)
);

-- ---------------------------------------------------------------------
-- 2) Perfis: quem é super_admin e quem é usuário comum. Só há 1 super_admin.
-- ---------------------------------------------------------------------
create table if not exists public.perfis (
  user_id   uuid primary key references auth.users(id) on delete cascade,
  email     text not null,
  papel     text not null default 'usuario' check (papel in ('super_admin','usuario')),
  ativo     boolean not null default true,
  convite   text,
  criado_em timestamptz not null default now()
);
create unique index if not exists um_unico_super_admin
  on public.perfis ((papel)) where papel = 'super_admin';

-- ---------------------------------------------------------------------
-- 3) Convites: códigos para criar conta.
-- ---------------------------------------------------------------------
create table if not exists public.convites (
  id        uuid primary key default gen_random_uuid(),
  codigo    text not null unique,
  usos      int  not null default 0,
  usos_max  int  not null default 1 check (usos_max >= 1),
  expira_em timestamptz,
  ativo     boolean not null default true,
  criado_em timestamptz not null default now()
);

-- ---------------------------------------------------------------------
-- 4) Configuração interna (ninguém acessa pelo app, só o servidor).
-- ---------------------------------------------------------------------
create table if not exists public.app_config (
  chave text primary key,
  valor text
);
insert into public.app_config (chave, valor)
values ('admin_email', 'SEU-EMAIL-PESSOAL@exemplo.com')     -- <<< TROQUE pelo seu e-mail
on conflict (chave) do update set valor = excluded.valor;

-- ---------------------------------------------------------------------
-- 5) Funções de apoio (rodam no servidor)
-- ---------------------------------------------------------------------
create or replace function public.eh_admin() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.perfis
                 where user_id = auth.uid() and papel = 'super_admin' and ativo)
$$;

create or replace function public.tem_acesso() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.perfis
                 where user_id = auth.uid() and ativo)
$$;

-- ---------------------------------------------------------------------
-- 6) PORTEIRO: toda conta nova passa por aqui.
--    - A primeira conta com o e-mail da super admin vira super admin (sem código).
--    - Qualquer outra pessoa só entra com um código de convite válido.
--    Se algo estiver errado, a criação da conta é desfeita por inteiro.
-- ---------------------------------------------------------------------
create or replace function public.ao_criar_usuario() returns trigger
language plpgsql security definer set search_path = public as $$
declare
  adm_email text;
  sem_admin boolean;
  cod text;
  c public.convites%rowtype;
begin
  select valor into adm_email from public.app_config where chave = 'admin_email';
  select not exists (select 1 from public.perfis where papel = 'super_admin') into sem_admin;

  if sem_admin and adm_email is not null and lower(new.email) = lower(adm_email) then
    insert into public.perfis (user_id, email, papel, ativo)
    values (new.id, new.email, 'super_admin', true);
    return new;
  end if;

  cod := upper(trim(coalesce(new.raw_user_meta_data ->> 'codigo', '')));

  select * into c from public.convites
   where codigo = cod and ativo and usos < usos_max
     and (expira_em is null or expira_em > now())
   for update;

  if not found then
    raise exception 'convite_invalido';
  end if;

  update public.convites set usos = usos + 1 where id = c.id;
  insert into public.perfis (user_id, email, papel, ativo, convite)
  values (new.id, new.email, 'usuario', true, c.codigo);
  return new;
end $$;

drop trigger if exists ao_criar_usuario on auth.users;
create trigger ao_criar_usuario
  after insert on auth.users
  for each row execute function public.ao_criar_usuario();

-- ---------------------------------------------------------------------
-- 7) REGRAS DE ACESSO (RLS): quem pode ler/escrever o quê.
-- ---------------------------------------------------------------------
alter table public.cantinho   enable row level security;
alter table public.perfis     enable row level security;
alter table public.convites   enable row level security;
alter table public.app_config enable row level security;   -- sem regras = ninguém acessa pelo app

-- Dados pessoais: cada pessoa só mexe nos SEUS, e só se estiver com acesso ativo.
-- (Nem a super admin consegue ler os dados das outras pessoas.)
drop policy if exists "dona le"       on public.cantinho;
drop policy if exists "dona insere"   on public.cantinho;
drop policy if exists "dona atualiza" on public.cantinho;
drop policy if exists "dona apaga"    on public.cantinho;
drop policy if exists cantinho_ler        on public.cantinho;
drop policy if exists cantinho_inserir    on public.cantinho;
drop policy if exists cantinho_atualizar  on public.cantinho;
drop policy if exists cantinho_apagar     on public.cantinho;
create policy cantinho_ler       on public.cantinho for select
  using (auth.uid() = user_id and public.tem_acesso());
create policy cantinho_inserir   on public.cantinho for insert
  with check (auth.uid() = user_id and public.tem_acesso());
create policy cantinho_atualizar on public.cantinho for update
  using (auth.uid() = user_id and public.tem_acesso())
  with check (auth.uid() = user_id and public.tem_acesso());
create policy cantinho_apagar    on public.cantinho for delete
  using (auth.uid() = user_id and public.tem_acesso());

-- Perfis: cada pessoa vê o próprio; a super admin vê todos e pode ativar/desativar.
drop policy if exists perfis_ler       on public.perfis;
drop policy if exists perfis_atualizar on public.perfis;
create policy perfis_ler       on public.perfis for select
  using (user_id = auth.uid() or public.eh_admin());
create policy perfis_atualizar on public.perfis for update
  using (public.eh_admin()) with check (public.eh_admin());

-- Convites: só a super admin vê, cria e desativa.
drop policy if exists convites_admin on public.convites;
create policy convites_admin on public.convites for all
  using (public.eh_admin()) with check (public.eh_admin());

-- Visitantes sem login não enxergam nada.
revoke all on public.cantinho, public.perfis, public.convites, public.app_config from anon;
revoke all on public.app_config from authenticated;

-- ---------------------------------------------------------------------
-- 8) PERMISSÕES MÍNIMAS para quem está logada.
--    Funciona tanto com "Conceda acesso à API para novas tabelas
--    automaticamente" LIGADO quanto DESLIGADO (o desligado é o recomendado).
--    As regras da seção 7 ainda decidem, linha por linha, quem pode o quê.
-- ---------------------------------------------------------------------
grant usage on schema public to authenticated;
grant select, insert, update, delete on public.cantinho to authenticated;
grant select, update                 on public.perfis   to authenticated;   -- sem criar/apagar perfis pelo app
grant select, insert, update, delete on public.convites to authenticated;
grant execute on function public.eh_admin(), public.tem_acesso() to authenticated;
