# Changelog — Meu Cantinho (assistente pessoal)

## [2.2.0] — 2026-12-17
### Adicionado: plano do nutricionista em PDF
- A tela **Dieta** agora aceita **PDF** além de imagem (PNG/JPG). Cada página do PDF é convertida numa imagem reduzida (até **10 páginas**) e guardada na conta, para consultar no celular sem precisar de leitor de PDF.
- Avisa o andamento ("Lendo a página 2 de 3…") e o resultado. Se o PDF tiver mais de 10 páginas, guarda as 10 primeiras e informa.
- Arquivo inválido ou sem internet (o PDF precisa baixar o leitor) mostra uma mensagem clara e **não apaga** o plano que já estava salvo.
- Segurança: o leitor de PDF (pdf.js 3.11.174) é carregado com **verificação de integridade (SRI)**, e usa `isEvalSupported:false`, a proteção oficial contra PDFs maliciosos nessa série.
- Planos já salvos (uma imagem) continuam aparecendo normalmente.

## [2.1.2] — 2026-12-17
### Adicionado
- **Olhinho 👁️ para mostrar a senha** na tela de login e no campo de trocar senha. Toque para ver o que digitou e toque de novo (🙈) para esconder.

### Corrigido
- O rodapé e a dica de Backup diziam que os dados "ficam só neste computador" e que "nada é enviado para a internet". Com a sincronização ligada isso não é verdade. Agora o rodapé explica que os dados ficam na conta, protegidos pelo login, e que ninguém mais os enxerga dentro do app.

## [2.1.1] — 2026-12-17
### Corrigido: espaço vazio na tela
- O conteúdo tinha largura máxima de 1100 px, o que deixava uma faixa rosa vazia à direita em telas largas (570 px numa tela de 1920 px). Agora ele **ocupa toda a largura** disponível.
- O painel do Início distribui os cartões sozinho em quantas colunas couberem (4 em tela grande).
- **Configurações** e **Administração** passaram a usar colunas que se ajustam à tela (3 em tela grande, 1 no celular), para os cartões não ficarem esticados.
- Em telas largas, os campos de texto de uma linha têm largura máxima, para não ficarem gigantes.
- Verificado em 1920, 1536, 1366, 1024, 768 e 375 px, em todas as telas: sem faixa vazia e sem barra de rolagem lateral.

## [2.1.0] — 2026-12-17
### Adicionado: Aparência (Configurações)
- **Temas de cores:** Rosa (padrão), Lilás, Pêssego, Menta e Céu. Mudam menu lateral, fundo, cartões, laço, calendário e a cor do navegador no celular. A escolha fica salva na conta.
- **Frase do topo editável.**
- **Foto do topo:** enviada pelo celular ou computador, cortada em círculo e reduzida automaticamente. Substitui o laço e fica guardada só na conta da pessoa. Botão para remover.

### Alterado
- Cores fixas do visual viraram variáveis (base para os temas). O tema Rosa continua idêntico ao anterior.
- **Mais seguro:** se a biblioteca de login não carregar (sem internet) e o aparelho nunca tiver feito login, o app não abre mais em modo local. Mostra "Sem conexão". Quem já entrou antes continua usando offline.

## [2.0.1] — 2026-12-17
### Ativado
- **Sincronização e login ligados:** o app agora aponta para o projeto Supabase pessoal (URL e chave *publishable*, que é pública por definição). A tela de login com código de convite passa a valer no site.

### Alterado
- Biblioteca do Supabase atualizada de 2.45.4 para **2.120.1**, compatível com as chaves novas (`sb_publishable_…`). O arquivo da biblioteca agora é carregado com **verificação de integridade (SRI)**: se for alterado no servidor, o navegador recusa.
- `sincronizacao.sql` agora concede **permissões mínimas** de forma explícita (seção 8). Assim o banco funciona com a opção "Conceda acesso à API para novas tabelas automaticamente" **desligada**, que é a configuração recomendada pelo Supabase. Revalidado em Postgres de teste: 33 verificações passaram nesse modo.

## [2.0.0] — 2026-12-16
### Adicionado: níveis de acesso e convites
- **Dois níveis:** *super admin* (uma só pessoa) e *usuária*. O banco de dados garante que só existe uma super admin.
- **Cadastro só com código de convite.** O porteiro roda no servidor (Supabase): sem código válido, a conta não é criada. Códigos têm limite de usos e validade, e a tela de login ganhou "Criar conta" com campo de código. O botão "Usar só neste aparelho" saiu da versão online.
- **Aba Administração** (só super admin): gerar e desativar convites, ver as pessoas e desativar/reativar o acesso, verificar e aplicar atualização do sistema.
- **Duas configurações:** *Configurações* (para todas: perfil, minha conta, privacidade, backup) e *Administração* (só super admin).
- **Bloqueio:** conta sem perfil ou desativada vê uma tela de acesso negado e o app não abre. Sem internet, vale o último nível de acesso confirmado neste aparelho.
- Dados pessoais continuam privados: nem a super admin lê os dados das outras pessoas (LGPD).
- `sincronizacao.sql` reescrito (perfis, convites, regras de acesso) e validado em Postgres de teste: 33 verificações passaram.

### Alterado
- Atualização do sistema saiu das Configurações comuns e foi para Administração.
- `COMO-CONFIGURAR.md` reescrito: níveis de acesso, convites e primeiro acesso.

## [1.8.0] — 2026-12-16
### Alterado (celular)
- **Menu lateral:** a barra de abas de baixo foi substituída por um menu lateral (gaveta), igual ao do computador. Abre pelo botão ☰ ou deslizando o dedo da borda esquerda, e fecha ao tocar fora ou deslizar para trás. O topo mostra o nome da tela atual.
- **Tela inicial enxuta:** no celular mostra só Resumo do dia, Último remédio, Gastos do mês e Metas. No computador continua completa.

## [1.7.1] — 2026-12-16
### Alterado
- **Celular igual ao computador:** fundo mais clarinho, cartões mais brancos, laço de volta no topo e caixinhas redondas cor-de-rosa (também no computador).

### Corrigido
- Calendário do Início ficava espremido no celular, com os números grudados.

## [1.7.0] — 2026-12-16
### Adicionado (Configurações)
- **Conta e acesso:** botão que abre o painel do Supabase direto na lista de usuários (para cadastrar quem pode entrar) e **troca de senha** dentro do app.
- **Privacidade e meus dados:** texto explicando onde os dados ficam e botão **Apagar todos os meus dados** (aparelho e nuvem), com dupla confirmação.
- **Sobre o app:** mostra a versão e verifica se há **atualização**, com botão "Atualizar agora".

## [1.6.1] — 2026-12-16
### Alterado
- Login **somente por convite**: o botão "Criar conta" saiu da tela de entrada. Quem pode acessar é cadastrado no painel do Supabase, e o cadastro aberto fica desligado.

## [1.6.0] — 2026-12-16
### Adicionado
- **Sincronização entre aparelhos (opcional):** login com e-mail e senha e envio automático dos dados para uma conta Supabase pessoal. Anotou no celular, aparece no computador.
- Funciona offline: as mudanças ficam pendentes e são enviadas quando a internet volta. Ao reabrir o app, ele busca o que foi mudado em outro aparelho.
- Cartão "Sincronização" em Configurações (sincronizar agora e sair da conta). Os dados do aparelho nunca são apagados ao sair.
- Opção "Usar só neste aparelho" na tela de login. Sem preencher a configuração, tudo continua local como antes.
- `sincronizacao.sql` (tabela com segurança por usuária), `COMO-CONFIGURAR.md` (passo a passo com Supabase e GitHub Pages), `index.html` (atalho para publicar no GitHub Pages) e `.gitignore` (impede subir backups com dados pessoais).

## [1.5.0] — 2026-12-16
### Adicionado
- **Versão de celular com cara de app:** barra de abas fixa embaixo (Início, Beleza, Saúde, Dinheiro, Mais) e menu "Mais" que sobe da parte de baixo com as outras telas.
- Topo compacto, abas internas que rolam para o lado e ficam fixas, cartões e botões maiores para o toque, e campos com fonte de 16 px (o celular não dá zoom ao digitar).
- Atalhos rápidos do Início em carrossel horizontal.
- Respeita a área segura de celulares com notch e pode ser adicionada à tela inicial.

### Corrigido
- Telas que ficavam mais largas que o celular (Dinheiro e Dieta) agora cabem na tela.

## [1.4.1] — 2026-12-16
### Alterado
- "Saúde & Enxaqueca" virou **Saúde diária**, pensada para qualquer pessoa. O sintoma acompanhado (padrão: dor de cabeça) tem nome editável em Configurações e pode ser desligado, escondendo os episódios e as pistas.

### Adicionado
- Campos de **humor** e **energia** (1 a 5) no "Como foi o meu dia".

## [1.4.0] — 2026-12-16
### Adicionado
- **Saúde & Enxaqueca ✚:** diário do dia (sono, estresse, água, cafeína, refeição pulada, tela, sol, álcool, TPM, cheiro forte, intensidade da dor), registro de crises com horário e intensidade, e **pistas** que comparam dias com dor e sem dor para sugerir possíveis gatilhos.
- **Remédios 💊:** botão "Tomei agora", horário da última dose com "há quanto tempo", registro de horário esquecido e histórico.
- **Filmes & Lugares ✦:** duas listas com check, com contador de feitos.
- **Ciclo:** campo "terminou em", duração de cada menstruação, duração média e aviso de menstruação em andamento.
- **Início:** cartões "Último remédio" e "Na minha lista".

### Corrigido
- Datas passaram a usar o horário local. Antes, depois das 21h o app registrava o dia seguinte (gastos, ciclo, agenda).

## [1.3.0] — 2026-12-16
### Adicionado
- **Novo visual:** menu lateral rosé com laço, saudação "Olá, {nome}!", fonte serifada e cartões translúcidos.
- **Painel Início:** resumo do dia (% da rotina: água, skincare manhã/noite, dieta), próximo cuidado capilar, calendário do mês, gastos do mês com limite e metas.
- **Cronograma capilar:** cuidados com intervalo em dias, botão "Fiz hoje" e cálculo do próximo.
- **Minhas Metas:** metas do mês com checklist.
- **Configurações:** nome e limite mensal de gastos.

### Alterado
- Abas reorganizadas em grupos (Beleza & Autocuidado, Alimentação, Financeiro, Organização, Meu Diário), com abas internas.
- Backup agora inclui metas, cronograma capilar, perfil e dieta do dia.

## [1.2.0] — 2026-12-16
### Adicionado
- **Backup 💾:** botões para baixar todos os dados num arquivo e restaurá-los em outro aparelho.
- Aviso no topo da página mostrando se o salvamento automático está funcionando.

### Alterado
- Uso 100% pessoal: os dados ficam somente neste computador, sem conta, sem publicação e sem nenhuma ligação com a empresa.

## [1.1.1] — 2026-12-16
### Corrigido
- Agenda: a palavra "amanhã" não fica mais grudada no nome do compromisso.
- Gastos: produtos de beleza (batom, esmalte, shampoo…) agora vão para a categoria Beleza.
- O salvamento não trava mais se o navegador bloquear o armazenamento.

## [1.1.0] — 2026-12-16
### Adicionado
- **Visual feminino:** tema rosa e lilás, cantos arredondados, título "Meu Cantinho" e emojis.
- **Ciclo 🌸:** salva as datas da menstruação e mostra dia do ciclo, fase, próxima menstruação e janela fértil estimada (média dos seus ciclos).
- **Beleza ✨:** rotina de skincare de manhã e de noite (checklist que zera a cada dia, com passos editáveis) e contador de copos de água.
- **Notas 📝:** bloco de notas em post-its coloridos, salvos automaticamente.
- **Desejos 🛍️:** lista de desejos com valor opcional e total que falta comprar.

## [1.0.0] — 2026-12-16
Primeira versão.

### Adicionado
- **Gastos:** anote em texto livre ("coxinha 8,50") e a categoria é escolhida automaticamente; total do mês, resumo por categoria, troca de categoria e exclusão.
- **Dieta:** plano semanal editável (6 refeições x 7 dias) com campo de trocas, cartão "Hoje eu como…" e envio da imagem do Canva para consulta.
- **Agenda:** compromissos em texto livre ("seg 11h-12 almoço") organizados em visão semanal, com destaque para o dia de hoje.
- Dados guardados somente no navegador do usuário (sem envio para a internet).
