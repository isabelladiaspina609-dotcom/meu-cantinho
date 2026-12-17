# Como colocar o Meu Cantinho no ar (com login, níveis de acesso e convites)

Tempo: cerca de 30 minutos, uma única vez. Depois, cada atualização é só subir o arquivo.

> **Regra de ouro:** use sempre contas **pessoais** (e-mail pessoal) em tudo abaixo. Nada de e-mail ou conta de trabalho.

## Quem pode fazer o quê

| | Super admin (só você) | Usuária |
|---|---|---|
| Usar o app e guardar seus dados | ✅ | ✅ |
| Ver os dados das outras pessoas | ❌ ninguém vê, nem você | ❌ |
| Gerar códigos de convite | ✅ | ❌ |
| Ver quem tem conta, desativar e reativar | ✅ | ❌ |
| Verificar e aplicar atualizações do app | ✅ (aba **Administração**) | ❌ |
| Enviar a atualização para o GitHub | ✅ (só a sua conta tem a senha do repositório) | ❌ |

Só existe **uma** super admin. O banco de dados impede que haja outra.

> **Importante:** esconder um botão na página não protege nada, porque o código da página é público. A proteção de verdade está nas regras do banco de dados (arquivo `sincronizacao.sql`). Por isso o passo 3 abaixo é o mais importante.

## Como alguém entra

1. A pessoa abre o link do site.
2. Toca em **"Tenho um código de convite · Criar conta"**.
3. Digita e-mail, senha e o **código** que você mandou.
4. Pronto: a conta é criada e ela entra. Nas próximas vezes, entra só com e-mail e senha.
5. Na primeira entrada aparece uma tela de **boas-vindas**: ela escolhe o próprio nome, o limite de gastos, o tema e se quer acompanhar algum sintoma. Cada pessoa começa do zero, com os próprios dados.

Sem código válido, a conta **não é criada**. Quem abrir o link sem convite não consegue usar o app.

---

## Parte 1: Supabase (onde os dados ficam)

1. Entre em **supabase.com** e crie uma conta com **e-mail pessoal**.
2. **New project**. Nome: `cantinho`. Em **Region**, escolha **South America (São Paulo)**. Crie uma senha do banco e guarde num gerenciador de senhas.
3. **SQL Editor → New query**. Abra o arquivo `sincronizacao.sql`, copie tudo e cole.
   **Antes de clicar em Run**, procure a linha marcada `<<< TROQUE` e troque `SEU-EMAIL-PESSOAL@exemplo.com` pelo e-mail pessoal que você vai usar como super admin. Faça essa troca **só dentro do Supabase**, não salve seu e-mail no arquivo do GitHub. Depois clique em **Run**. Deve aparecer "Success".
4. **Authentication → Sign In / Providers → Email**:
   - **Desligue "Confirm email"** (assim a conta já nasce pronta).
   - **Deixe "Allow new users to sign up" LIGADO.** Quem barra os intrusos é o código de convite, verificado pelo banco de dados.
5. **Project Settings → API**: copie a **Project URL** e a **anon public key**.
   ⚠️ **Nunca use a chave `service_role`.** Ela dá acesso total e não pode ir para a página.
6. Abra `assistente.html` no Bloco de Notas, procure `const NUVEM={url:'',chave:''};` e preencha:
   ```
   const NUVEM={url:'https://xxxx.supabase.co',chave:'eyJ...'};
   ```
   (A chave `anon` foi feita para ficar na página. Quem protege os dados são as regras do passo 3.)

## Parte 2: GitHub Pages (o link)

Já feito: o site fica em `https://SEU-USUARIO.github.io/meu-cantinho/`. Para atualizar, suba o `assistente.html` novo (pelo site do GitHub ou pedindo para eu enviar) e espere 1 ou 2 minutos.

## Parte 3: Seu primeiro acesso (faça logo depois do passo 3)

1. Abra o link → **Tenho um código de convite · Criar conta**.
2. Use **o mesmo e-mail** que você colocou no SQL, uma senha forte, e **deixe o código em branco**.
3. Você entra como **👑 super admin**, e aparece **Administração** no menu.

⚠️ Faça isso **antes de divulgar o link para qualquer pessoa**. Enquanto a super admin não criar a conta, alguém que soubesse o seu e-mail poderia criá-la primeiro. Depois que você entra, essa porta se fecha para sempre.

## Convidar alguém

1. Menu → **Administração → Convites**.
2. Escolha quantas pessoas podem usar e por quantos dias vale → **Gerar código**.
3. Toque em **Copiar** e envie o código só para quem você quer deixar entrar.
4. Quando o limite de usos acaba ou o prazo vence, o código para de valer sozinho. Você também pode **Desativar** um código na hora.

## Tirar o acesso de alguém

**Administração → Pessoas → Desativar.** A pessoa perde o acesso na hora (os dados dela continuam guardados e protegidos, e voltam se você **Reativar**). Para apagar uma conta por completo, use o botão **Abrir painel do Supabase** na mesma tela.

## Cuidados

- **Quem aparece nos envios ao GitHub:** configure o e-mail **pessoal** (ou o "noreply" do GitHub) antes de enviar.
- **Repositório público = código público.** Por isso nenhum dado, backup ou chave secreta pode ir para lá.
- **Seus dados** ficam no Supabase, na sua conta, protegidos pelo login. Use uma senha forte e não a reutilize.
- Esqueceu a senha? No painel do Supabase, em **Authentication → Users**, dá para redefinir.
