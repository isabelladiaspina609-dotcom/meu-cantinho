-- Meu Cantinho: tabela de sincronização
-- Cole tudo isto no Supabase: menu "SQL Editor" > "New query" > cole > "Run".

create table if not exists public.cantinho (
  user_id    uuid        not null default auth.uid() references auth.users(id) on delete cascade,
  k          text        not null,
  v          jsonb,
  updated_at timestamptz not null default now(),
  primary key (user_id, k)
);

-- Segurança: cada pessoa só enxerga e mexe nas PRÓPRIAS linhas.
alter table public.cantinho enable row level security;

create policy "dona le"       on public.cantinho for select using (auth.uid() = user_id);
create policy "dona insere"   on public.cantinho for insert with check (auth.uid() = user_id);
create policy "dona atualiza" on public.cantinho for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "dona apaga"    on public.cantinho for delete using (auth.uid() = user_id);
