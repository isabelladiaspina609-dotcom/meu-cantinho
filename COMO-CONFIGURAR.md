# Como colocar o Meu Cantinho no ar (sincronizando entre aparelhos)

Tempo: cerca de 30 minutos, uma única vez. Depois, cada atualização é só subir o arquivo.

> **Regra de ouro:** use sempre contas **pessoais** (e-mail pessoal) em tudo abaixo. Nada de e-mail ou conta de trabalho.

## Visão geral

| Peça | Para que serve | Onde |
|---|---|---|
| **Supabase** | Guarda seus dados na nuvem (só você acessa, com login) | supabase.com |
| **GitHub Pages** | Dá um link para a página, para abrir no celular e no computador | github.com |

A página (o código) fica pública no GitHub. **Seus dados nunca ficam no GitHub**: ficam no Supabase, protegidos pelo seu login.

---

## Parte 1 — Supabase (onde os dados ficam)

1. Entre em **supabase.com** e crie uma conta com **e-mail pessoal**.
2. Clique em **New project**. Nome: `cantinho`. Em **Region**, escolha **South America (São Paulo)**. Crie uma senha do banco e guarde num gerenciador de senhas.
3. Quando o projeto abrir, vá em **SQL Editor** → **New query**. Abra o arquivo `sincronizacao.sql` desta pasta, copie tudo, cole e clique em **Run**. Deve aparecer "Success".
4. Vá em **Authentication** → **Sign In / Providers** → **Email** e **desligue "Confirm email"** (assim a conta já nasce pronta para entrar).
   Depois, na mesma área (**Sign In / Providers**), **desligue "Allow new users to sign up"**. Assim **ninguém consegue criar conta sozinho**: só entra quem você cadastrar.
   Para cadastrar quem pode acessar (você e quem mais você quiser): **Authentication → Users → Add user → Create new user**. Digite o e-mail e uma senha e marque **Auto Confirm User**. Repita para cada pessoa.
5. Vá em **Project Settings** → **API** e copie estes dois itens:
   - **Project URL**
   - **anon public key**

   ⚠️ **Nunca use a chave `service_role`.** Ela dá acesso total e não pode ir para a página.
6. Abra `assistente.html` com o Bloco de Notas, procure `const NUVEM={url:'',chave:''};` e preencha:
   ```
   const NUVEM={url:'https://xxxx.supabase.co',chave:'eyJ...'};
   ```
   (A chave `anon` é feita para ficar na página. Quem protege seus dados é o login e a regra de segurança do passo 3.)

## Parte 2 — GitHub Pages (o link)

1. Entre em **github.com** com conta **pessoal**.
2. **New repository** → nome `meu-cantinho` → **Public** (o plano gratuito só publica páginas de repositórios públicos) → crie.
3. Envie os arquivos desta pasta: `assistente.html`, `index.html`, `CHANGELOG.md`, `.gitignore`.
   - Pelo site: **Add file → Upload files**, arraste e confirme.
   - **Não envie** `sincronizacao.sql` nem nenhum arquivo `...backup...json`.
4. Vá em **Settings → Pages**. Em **Branch**, escolha `main` e `/ (root)` → **Save**.
5. Em 1 ou 2 minutos aparece o link, algo como `https://seunome.github.io/meu-cantinho/`. É ele que você abre no celular e no computador.

## Parte 3 — Primeiro acesso

1. Abra o link. Aparece a tela de login: entre com o e-mail e a senha que você cadastrou no Supabase (passo 4 da Parte 1).
2. No celular, abra o mesmo link e entre com o mesmo e-mail e senha.
3. Dica de app: no celular, abra o menu do navegador e escolha **Adicionar à tela inicial**.

Na primeira vez, os dados que já estavam naquele aparelho sobem para a nuvem. Depois, tudo sincroniza sozinho.

## Subindo atualizações

Quando eu (ou você) mudar o `assistente.html`: no repositório, **Add file → Upload files**, envie o arquivo novo e confirme. Em 1 ou 2 minutos o link já mostra a versão nova. Seus dados não são afetados.

## Cuidados importantes

- **Quem aparece nos commits:** o Git guarda um e-mail em cada envio. Se você usar o Git no computador do trabalho, configure o e-mail **pessoal** (ou o e-mail "noreply" do GitHub) antes de enviar. Pelo site do GitHub, isso já é automático.
- **Repositório público = código público.** Por isso nenhum dado, backup ou chave secreta pode ir para lá. O `.gitignore` já ajuda a evitar o pior.
- **Seus dados** (saúde, gastos) ficam no Supabase, na sua conta. Use uma senha forte e não a reutilize.
- Esqueceu a senha? No painel do Supabase, em **Authentication → Users**, dá para redefinir.
