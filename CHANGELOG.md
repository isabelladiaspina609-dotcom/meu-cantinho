# Changelog — Meu Cantinho (assistente pessoal)

## [6.3.0] — 2026-12-17
### Diário com senha
- Em **Configurações → Diário com senha** você protege **Meu diário, Memórias, Mural de memórias, Pequenas coisas e Cartas ao futuro**. O conteúdo é embaralhado (AES-GCM, chave derivada da senha com PBKDF2) **no seu aparelho**, antes de ir para a nuvem: quem administra o servidor vê só texto ilegível. A senha não é enviada nem guardada.
- Com o diário trancado, essas telas pedem a senha; as outras abas funcionam como sempre. Tranca sozinho depois de **15 minutos parado** e pelo botão **Trancar agora**. Dá para **trocar a senha** e **desativar** a proteção. **Esqueci a senha** apaga o diário protegido (com confirmação digitando APAGAR) para recomeçar.
- O backup guarda o diário protegido **embaralhado**. Registros do diário protegido não entram nos Favoritos (o título ficaria em texto aberto).
- Aviso claro na tela: se a senha for esquecida, ninguém consegue recuperar o diário.
### Nome
- **Caixinhas** agora se chama **Cofrinho dos sonhos** no menu, na busca e na Ajuda. Os dados e a tela continuam os mesmos.

## [6.2.0] — 2026-12-17
### Novidades (tudo em Início, sem mudar nenhuma aba que já existia)
- **Visão geral**: cartões com gastos do mês, metas, caixinhas, compromissos, autocuidado, água e dieta do dia, leitura e datas, mais **destaques** do dia (limite, meta quase lá, backup atrasado).
- **Relatório mensal**: total, comparação com o mês anterior, gastos por dia e por categoria (gráficos), metas e atividades do mês. **Histórico**: setas e atalhos para meses anteriores. Exporta os gastos em **CSV** e o relatório em **PDF** (impressão).
- **Favoritos**: ☆ no topo guarda a página; **Favoritar** dentro de qualquer registro. Tudo reunido em Início → Favoritos e sincronizado.
- **Conquistas**: 20 conquistas que se desbloqueiam sozinhas, com confete e mensagem. Quem já usa o app não recebe comemorações retroativas.
- **Busca inteligente**: agora acha várias palavras juntas (em qualquer ordem) e também páginas, metas, datas e o plano alimentar.
- **Personalização**: tema **Vintage** (creme e rosa antigo), cinco estilos de fundo (cena, creme liso, bolinhas, listras, florzinhas) e **suas próprias frases** do dia, com opção de misturar com as do app.
- **Backup**: o app lembra a data do último backup e avisa quando faz mais de 30 dias. O arquivo agora se chama bella-vie-backup.
### Menu mais limpo
- O grupo **Mais** virou uma lista compacta, sem quebra de linha, com a página ativa discreta e barra de rolagem fina.
- Nenhuma aba, nome ou dado foi alterado; o armazenamento e o banco continuam iguais (três chaves novas na mesma tabela).

## [6.1.0] — 2026-12-17
### Plano semanal legível
- A tabela de caixinhas pequenas foi substituída por **duas visões**: **Dia** (um cartão por refeição, com horário, o prato em lista e **Pode trocar por** em linhas separadas) e **Semana** (resumo em tabela, cada refeição em até quatro linhas). A edição abre numa **janela** com espaço de verdade. O que você escreveu à mão e todos os dados continuam iguais.
- Quem já tinha a semana preenchida por versões anteriores recebe a regra nova (uma opção por dia, trocas como pratos completos) **sozinho, uma vez**; o que foi escrito à mão nunca é alterado. O botão agora se chama **Atualizar a semana com o plano**.
### Polaroides maiores e mais bonitos
- **Três polaroides** na tela inicial (antes eram dois), **bem maiores** (cerca de 180 x 230), com moldura branca, **fita adesiva**, sombra suave e leve inclinação. O recado virou um bilhete creme. Há um campo para a terceira foto em Configurações → Aparência. Em telas baixas o mural diminui sozinho.

## [6.0.0] — 2026-12-17
### Lupinha de cores e tema personalizado
- Em **Configurações → Aparência → Criar o meu tema**: escolha uma cor e o app sugere **cinco paletas** que combinam (tom sobre tom, duas vizinhas, contraste suave e aquarela). No Chrome e no Edge do computador há também a **lupinha**, que aponta para qualquer cor da tela. A paleta escolhida vira o tema **"Meu tema"** e muda o app inteiro, inclusive a cena de fundo da tela inicial. Os seis temas que já existiam continuam.
### Novas abas
- **Cantinho da leitura** (Mais): **Livros** (quero ler, lendo, lido, com nota em estrelas, data e frases favoritas) e **Frases favoritas**.
- **Contagem regressiva** (Rotina): quantos dias faltam para aniversários, viagens, presentes e eventos. As **datas especiais, viagens e presentes já cadastrados aparecem sozinhos**. Eventos próprios podem repetir todo ano. Inclui um **calendário do mês com pontinhos** nos dias marcados.
- **Meu autocuidado** (Mais): consultas, cuidados pessoais, atividades e lembretes, com repetição, horário e botão "Marcar como feito". Entram nos lembretes da tela inicial.
- **Mural de memórias** (Diário): as memórias do Diário viram **polaroides** com fita adesiva. Tocar em uma abre a memória. Sem duplicar dados.
- **Cofrinho dos sonhos**: é a tela **Finanças → Caixinhas**, já existente; ganhou esse nome no título.
### Tela inicial e melhorias
- Início com **Próximos compromissos** (cronograma, datas e viagens) e **Resumo das metas** (metas do mês e caixinhas) com barras de progresso.
- **Metas do mês** com barra de progresso; **calendário do Início** com marcações.
- **Mensagens delicadas** ao concluir metas, itens de beleza, desejos, cuidados, dieta e metas das caixinhas.
- **Animações suaves** ao trocar de tela, nas barras e nos botões (respeitam a opção "reduzir movimento" do aparelho). Fio dourado sob os títulos, textura de papel muito leve e fita adesiva nas caixinhas.
### Privacidade e sincronização (revisão)
- Textos de privacidade corrigidos para dizer a verdade: **dentro do app só você vê o que anota; quem administra o servidor tem, tecnicamente, acesso ao banco de dados**; só os recursos que usam a internet (fotos de destinos e receitas, leitura de PDF e imagens) saem do aparelho, e apenas o nome do lugar ou do prato é consultado.
- Revisadas as chaves sincronizadas: as novas abas usam o mesmo armazenamento das atuais (m_livros, m_frafav, m_auto) e a chave contagem, e entram no backup e na sincronização. Nenhuma tabela do banco foi alterada.

## [5.0.0] — 2026-12-17
### Caixinhas de poupança
- Nova tela **Finanças → Caixinhas**: crie metas (ex.: "Comprar um apê") com valor total, prazo opcional e quanto guardar por **mês** ou por **semana**. Toque em **Guardar** (ou **Retirar**) a cada valor.
- **Anel de progresso** (quanto já foi e quanto falta) e **barra da meta do período** que muda de cor: rosa no começo, amarelo da metade em diante e verde ao bater a meta. Previsão de quando a meta é alcançada no ritmo atual e de quanto guardar por período para chegar no prazo. Histórico dos lançamentos.
- A busca do topo encontra as caixinhas. Nova chave sincronizada: `poupanca`.
### Gastos mais bonitos
- **Resumo do mês** com anel do limite (verde até 70%, amarelo de 70% a 100%, rosa-vermelho quando passa) e quanto resta.
- **Categorias** com ícone e barra colorida; **lançamentos** em linhas, em vez de tabela.
### Ciclo e Saúde
- **Ciclo**: anel com as fases (menstruação, folicular, fértil e lútea) e marcador do dia de hoje.
- **Saúde**: campos do dia em cartões e as marcações em formato de pílulas.
- Ajuda ganhou o assunto Caixinhas.

## [4.9.1] — 2026-12-17
### "Pode trocar por" com pratos de verdade
- O campo **"Pode trocar por"** deixou de mostrar setas e listas soltas ("Frango → Boi · Lentilha → …"). Agora traz **o prato completo dos próximos dois dias**, montado só com o que o nutri passou. Ex.: hoje Frango + Lentilha + Abobrinha…; trocar por: "Boi + Feijão + Mandioquinha…" ou "Frango + Ervilha + Abóbora…".
- O campo virou uma caixa de duas linhas, que cabe o prato inteiro.

## [4.9.0] — 2026-12-17
### Plano: uma opção por dia e as outras como troca
- Onde o nutricionista escreve **"A ou B"** (ou "— ou —", ou listas como "Arroz, Batata ou Abobrinha"), o app **escolhe uma opção por dia**, variando ao longo da semana, e coloca as **outras opções em "Pode trocar por"**. As "Alternativas" do plano (ex.: feijão: ervilha, grão-de-bico, lentilha) entram como trocas.
- Funciona com o prato todo: cada item do almoço varia por conta própria (frango ou boi, arroz ou batata ou abobrinha, os legumes e as folhas), sempre só com o que o nutri liberou.
- Todas as refeições, do café da manhã à ceia, entram na tabela.
- Quando existe uma lista de sugestões, ela continua mandando.
### Menu
- Os itens do **Mais** agora seguem o mesmo padrão dos principais: mesma letra, mesmo tamanho, ícones de linha e mesmo espaçamento. Com o Mais aberto o menu **rola**, em vez de espremer os itens.

## [4.8.0] — 2026-12-17
### Leitura de foto, print e PDF de imagem
- O app agora **lê o texto de fotos, prints e PDFs feitos de imagem** (OCR em português), tanto no envio do **Plano original** quanto na caixa de **Sugestões do nutricionista**. O resultado passa pelo mesmo leitor de plano: preenche a semana, os horários e o cronograma.
- **Tudo no aparelho**: a imagem não é enviada para lugar nenhum. Na primeira vez baixa o leitor (cerca de 6 MB); o programa é verificado por assinatura de integridade (SRI), como o leitor de PDF, e o idioma vem de uma versão fixa e imutável.
- A imagem é preparada antes da leitura (tamanho, tons de cinza, contraste, fundo escuro invertido) e há correções para erros comuns ("g" lido como "9", "Iogurte" lido com L).
- Avisos de progresso ("Baixando o leitor…", "Lendo o texto 40%") e aviso para conferir os itens, já que leitura de imagem pode errar uma letra.

## [4.7.1] — 2026-12-17
### Leitor do plano do nutricionista entende o formato real
- Títulos com **emojis** (🌅 Desjejum, ☀️ ALMOÇO, 🍎 LANCHE DA TARDE…) e com **barra** ("ALMOÇO | 12:00 às 12:30").
- **Horários de início e fim** mesmo com espaços soltos pelo PDF ("0 7 :00 às 0 7 : 3 0", "09 :00 às 09 30"). O cronograma mostra cada refeição com a duração real (ex.: 7h–7h30). "Horário livre" fica sem horário.
- **Itens que se somam**: no plano, os itens de uma refeição formam um prato único (frango + feijão + arroz + legumes + folhas). **"— ou —"** separa as opções (ex.: Sanduíches ou Legumes com proteína ou Crepioca).
- **"Alternativas"** viram "Pode trocar por" (ex.: "Feijão: Ervilha, Grão-de-Bico ou Lentilha; Arroz: Mandioquinha, Abóbora…").
- Conserta falhas do PDF: "S anduiches", "Gr ã o - de - Bico", "C enoura", "15 0g".
- Dois botões ao colar o texto: **Organizar como plano** (repete todo dia) e **Organizar como sugestões** (um prato por dia).

## [4.7.0] — 2026-12-17
### Editar compromisso, busca de verdade e Ajuda
- **Editar compromisso** no cronograma: ao tocar num compromisso abre uma janela para mudar o nome, o dia, o início e o fim, ou apagar. O app confere o horário (fim depois do início).
- **Busca de verdade** no topo ("Pesquisar no Bella Vie"): procura em gastos, cronograma, notas, desejos, receitas prontas e em todos os cadastros (closet, viagens, documentos, presentes e outros). Mostra os resultados enquanto você digita; tocar leva à tela certa. Se não achar, oferece pedir ideias ao Espelho meu. No celular, a busca abre pela lupa ao lado do nome da tela.
- **Ajuda**: nova tela no menu, com 10 assuntos (primeiros passos, gastos, cronograma, plano do nutricionista, receitas, pesquisa, tela inicial, conta e backup, privacidade e o que fazer se algo não funcionar).

## [4.6.0] — 2026-12-17
### Dieta: plano original repete todo dia; sugestões variam um prato por dia
- **Plano original do nutricionista (PDF)**: o app lê o texto, preenche a tabela e **repete o mesmo plano em todos os dias da semana**. Se uma refeição tem mais de uma opção, mostra "opção 1 ou opção 2".
- **Lista de sugestões**: quando ela é enviada, o app passa a deixar **uma sugestão por dia**, girando pela lista. Refeições sem sugestão continuam com o plano original.
- O que a pessoa já escreveu à mão nunca é sobrescrito.
- **Avisos claros** ao enviar o plano: diz se leu, quantos itens e horários achou, ou o motivo de não ter preenchido (PDF só de imagem, imagem, nomes de refeição não reconhecidos). O texto lido aparece na caixa de Sugestões para conferência.
- **Leitor de PDF melhorado**: reconhece nomes em maiúsculas, "Merenda", "Opção 1/2" (guarda o prato), prato na mesma linha do nome da refeição, e não confunde "Opção 1:" com horário.
### Mural
- **Polaroides um pouco maiores** (142 x 190 e 155 x 236), sem encostar no recado nem na Frase do dia.

## [4.5.1] — 2026-12-17
### Frase do dia menor e que troca sozinha
- O cartão da **Frase do dia** ficou bem menor (de 727 x 143 para 520 x 92 no computador; também menor no celular).
- A **frase muda sozinha a cada 2 minutos**, com uma troca suave, enquanto a tela inicial está aberta. Cada vez que o app abre, começa por uma frase diferente.

## [4.5.0] — 2026-12-17
### Novo cronograma semanal (substitui a Agenda semanal)
- **Cronograma que se repete toda semana**, como os que os psicólogos pedem: grade de horários com cada compromisso do tamanho da sua duração, em **3 visões**: **Semana** (grade), **Dia** (um dia por vez, padrão no celular) e **Lista**.
- Os compromissos já cadastrados continuam (nenhum dado foi alterado). Adicionar continua do jeito natural ("seg 11h-12 almoço"). Toque num compromisso para apagar.
- **Cores por categoria** escolhidas pela palavra: Pessoal, Saúde, Trabalho, Beleza e Refeição. Hoje fica destacado, com a linha do horário atual.
- **Compromissos sobrepostos** ficam lado a lado.
### Horários das refeições do nutricionista
- O leitor de PDF agora também **lê o horário de cada refeição** ("Café da manhã - 07h00", "09:30 - Lanche da manhã", "Almoço (12h30)", "Ceia 21h30"…).
- Os horários aparecem na tabela da Dieta, no "Hoje eu como…" e no **cronograma**, como blocos de refeição (tracejados) com o prato do dia. Dá para **editar cada horário** em Sugestões do nutricionista, e desligar as refeições no cronograma.
- Nova informação sincronizada junto de `dieta_sug` (campo `h`).

## [4.4.3] — 2026-12-17
### Foto de fundo só na tela inicial
- A **foto de fundo** (a cena padrão ou a foto escolhida pela pessoa) aparece **somente no Início**. Nas outras abas vale a **cor do tema** escolhido, com cartões normais, como antes. Vale também no celular.

## [4.4.2] — 2026-12-17
### Mural: polaroides no tamanho original, só o recado diminui
- Os **polaroides voltaram ao tamanho original** (123 x 166 e 135 x 205), mantendo o visual leve de vidro.
- Só o **quadro do recado** ficou menor (132 x 80), logo abaixo dos polaroides, sem sobrepor.

## [4.4.1] — 2026-12-17
### Mural minimalista de verdade e saudação mais afastada das flores
- Os quadrinhos do mural (molduras e recado) agora são **quadrados de vidro finos**, alinhados e sem inclinação, sem alfinete, sem sombra e com o coração bem discreto. O recado ficou menor, no mesmo estilo.
- A **saudação "Olá, Bella! ♡" foi puxada para a esquerda** e o tamanho se ajusta à largura da tela, para o nome e o coração não encostarem mais nas flores, mesmo em telas menores.
- Divisor de coração sob a frase ficou mais visível.

## [4.4.0] — 2026-12-17
### O fundo acompanha a cor do tema
- A cena do fundo (flores, livros, vela, café e a gatinha) **muda de cor junto com o tema** (Rosé, Menininha, Lilás, Pêssego, Menta e Céu), mantendo o desenho. Só o fundo padrão muda de cor; uma foto de fundo própria nunca é alterada. No celular também.
- O item ativo do menu, o título da Frase do dia e as sombras agora seguem a cor do tema.
### Mural mais minimalista
- Por padrão, o mural mostra **só o recado**, em um cartão de vidro leve. Polaroides só aparecem quando a pessoa escolhe "Polaroides com as minhas fotos" (ou as molduras com coração), e estão menores, translúcidas e sem sombra pesada.
### Ajustes
- Nas telas que não são o Início, a data não fica mais escondida atrás da busca.
- O aviso de privacidade, que passava por cima da imagem no Início, virou uma linha pequena no canto inferior.

## [4.3.1] — 2026-12-17
### Lista de compras
- O botão **"Limpar comprados"** passou a se chamar **"Limpar lista de compras"**. Ao tocar: se houver itens já comprados, pergunta primeiro se quer apagar só eles; se cancelar, pergunta se quer apagar a lista inteira (com a quantidade de itens). Nada é apagado sem confirmação.

## [4.3.0] — 2026-12-17
### Tela igual ao modelo aprovado
- **Fundo padrão = o cenário do modelo** (`fundo-padrao.jpg`, 88 KB): a imagem aprovada, com o menu, os textos, as pílulas, os polaroides e o painel retirados, para os elementos de verdade (que mudam todo dia) ficarem por cima. Sem filtro por cima da foto. Quem escolher uma foto própria em Configurações continua usando a sua.
- **Posições conferidas com o modelo** em tela de 1600 x 900: menu lateral (itens em serifa, ícones maiores, item ativo em gradiente rosa), busca, pílula de data e hora, sino e perfil, saudação centralizada com o divisor de coração, mural (polaroides e post-it rosado, letra cursiva) e Frase do dia fixa no canto inferior com laço.
- A tela inicial não rola mais no computador.
- Celular: fundo em rolagem normal, com leve véu claro atrás do texto para manter a leitura.

## [4.2.0] — 2026-12-17
### Visual "Bella Vie": a tela como no modelo
- **Novo nome: Bella Vie** (título, logo, login, boas-vindas, configurações). Logo com laço, "Bella Vie" e "Organize • Cuide • Sonhe ♡".
- **Menu lateral flutuante de vidro**, com **ícones de linha** (casa, calendário, brilhos, cifrão, chapéu de chef, estrela, avião, três pontos, engrenagem) e o botão **✦ Você consegue ♡** no rodapé. As abas continuam as mesmas.
- **Topo**: busca em pílula de vidro, pílula de **data e hora**, sino com ponto vermelho (lembretes dos próximos 7 dias) e botão de perfil.
- **Saudação grande** "Olá, Bella! ♡", frase em itálico e divisor com coraçãozinho; frase padrão passou a "Que seja um dia leve, produtivo e cheio de coisas boas!".
- **Frase do dia** em cartão de vidro no canto inferior, com laço, foto redonda e título "✦ Frase do dia ♡".
- Os corações dessa tela agora **são mantidos** mesmo no modo de enfeites discretos.
- **Fundo padrão opcional**: se existir o arquivo `fundo-padrao.jpg` ao lado do app, ele vira o fundo de quem não escolheu uma foto própria.

## [4.1.0] — 2026-12-17
### Dieta: o app lê o PDF do nutricionista e preenche a semana
- Novo envio de **PDF** no cartão "Sugestões do nutricionista". O app **lê o texto do PDF** (no próprio navegador), separa por refeição e **já preenche a tabela da semana**. Funciona também ao enviar o PDF em "Plano original do nutricionista".
- Regras de preenchimento: dia da semana no texto → vai para aquele dia; **várias opções** na mesma refeição → alternam pelos dias (com outra opção em "pode trocar por"); **uma só opção** → repete **igual em todos os dias**. O que você já escreveu à mão nunca é sobrescrito.
- O leitor entende "Café da manhã", "Lanche", "Almoço", "Jantar", "Ceia", "Refeição 1 a 6", "Pré/Pós-treino", ignora horários no título e **preserva as quantidades** (ex.: "1 fatia de pão").
- Limite: PDF que é só imagem (sem texto) e fotos/prints não podem ser lidos (não há leitura de imagem). O app avisa e permite colar o texto.
- Corrigido o layout das listas por refeição (estavam desalinhadas) e a caixa de texto (estreita).

## [4.0.0] — 2026-12-17
### Nova tela inicial (inspirada no modelo da Bella) e menu enxuto
- **Início limpo** (padrão): saudação, frase do topo, **mural** e cartão **Frase do dia** (30 frases que giram por dia; usa a sua foto do topo, se houver). Os cartões antigos continuam disponíveis em **Configurações → Aparência → Tela inicial → Completa**.
- **Mural do Início** (computador): duas molduras de polaroide e um **post-it com o seu recado**. Cada pessoa tem o seu: pode usar as próprias fotos, deixar as molduras com coraçõezinhos, mostrar só o recado ou esconder tudo.
- **Foto de fundo** opcional: com ela, os cartões e o menu viram **vidro fosco**. Sem foto, fundo rosa com reflexo de luz de janela.
- **Topo de vidro** (computador): busca que leva ao Espelho meu, data e hora, sino com o número de lembretes dos próximos 7 dias e atalho para as Configurações.
- **Menu com 8 itens**: Início, Rotina, Beleza, Finanças, Receitas, Sonhos, Viagens e **Mais** (Espelho meu, Estilo & Closet, Alimentação, Saúde diária, Meu Diário, Inspirações, Metas & Futuro). Viagens passou a ter menu próprio. Nomes mais curtos.
### Ideias já nas telas vazias
- Em vez de um botão, as telas vazias (Meu livro de receitas, Looks, Ideias, Passeios, Presentes, Viagens e Wishlist de beleza) mostram **"Ideias para começar"**, com botão Adicionar (ou Ver e salvar). As ideias giram a cada dia.
- **Fotos da internet** nas receitas (Wikimedia Commons) e nos destinos (Wikipédia). Só o nome do prato ou do lugar é consultado.
- Novas chaves sincronizadas: `mural_f1`, `mural_f2`, `foto_fundo`.

## [3.5.0] — 2026-12-17
### Novo: Espelho meu
- Nova tela **Espelho meu** (menu lateral, logo abaixo do Início): você escreve o que quer ("look para jantar", "passeio sozinha", "presente para mãe", "viagem de praia no frio", "receita com ovo") e ela mostra ideias, agrupadas por tela. **Adicionar** abre o editor já preenchido, para você conferir e salvar.
- Catálogo próprio (looks, passeios e ideias de programas, presentes, itens de beleza, destinos de viagem) e as 30 receitas prontas.
- A busca entende a palavra-chave da tela (look, passeio, presente, viagem, beleza, receita) e só mostra aquele tipo, e ignora palavras soltas.
- **Destinos** trazem foto e resumo da Wikipédia (só o nome do lugar é consultado). Links **Pinterest** e **Google** abrem em nova aba só quando você toca; nada é enviado antes.
- Sem ideia pronta, a tela mostra dicas de palavras e os links de busca. Sem pesquisa, mostra "Ideias de hoje".
- Telas vazias (Looks, Ideias, Passeios, Presentes, Viagens, Beleza, Receitas) ganharam o botão **Pedir ideias ao Espelho meu**.
- Sem IA: as sugestões vêm de catálogos e regras, então funcionam sem chave e sem custo.

## [3.4.0] — 2026-12-17
### Dieta: sugestões do nutricionista
- Novo cartão **Sugestões do nutricionista**: cole o texto que o nutri mandou e toque em **Organizar**. O app separa por refeição (café, lanches, almoço, jantar, ceia) e, quando o texto traz dia da semana, já preenche a tabela. Campos que você já escreveu nunca são sobrescritos.
- Lista editável do que o nutri liberou, por refeição.
- Botões **Sugerir os pratos de hoje** e **Preencher a semana (só os vazios)**: usam **somente** itens da lista do nutri, giram sem repetir em dias seguidos e sugerem como "pode trocar por" outro item da mesma lista. Campos sugeridos ficam em itálico e, ao editar, viram seus.
- "Hoje eu como…" mostra a sugestão do dia (marcada com 💡) quando a refeição ainda está vazia.
- Nova chave sincronizada: `dieta_sug`.
- O app **não lê foto de plano** (sem OCR): funciona com texto colado.

## [3.3.0] — 2026-12-17
### Viagens: foto do destino
- Ao salvar uma viagem nova sem foto, abre uma **galeria de fotos do destino** (artigo da Wikipédia) para você escolher. Só o nome do destino é consultado. Também há o botão **Buscar foto do destino** no cartão e no editor, e o crédito da foto fica registrado.
- Cartão de viagem sem foto ficou menor, com ícone ✈ (antes era um bloco rosa vazio).

## [3.2.1] — 2026-12-17
### Corrigido: espaços vazios no Início
- Em telas largas, os cartões do Início ficavam presos a linhas de alturas diferentes e deixavam buracos rosa (ao lado do "Lembretes", embaixo da frase, na terceira coluna). Agora os cartões **se encaixam uns embaixo dos outros**, sem buracos entre eles, em até **3 colunas**. No celular, nada mudou.

## [3.2.0] — 2026-12-17
### Boas-vindas: cada conta nova começa do zero
- **Tela de boas-vindas** na primeira entrada de cada conta: a pessoa escolhe **como quer ser chamada** (obrigatório), **limite de gastos por mês**, **sintoma a acompanhar** (opcional), **tema** (a prévia muda ao vivo) e **enfeites**. Há o botão **"Preencher depois"**, e tudo pode ser mudado em Configurações.
- Conta nova não herda mais nada da Bella: o nome, o limite de R$ 1.000 e o sintoma "dor de cabeça" eram valores de exemplo e agora começam **em branco**. Sem nome, a saudação é só "Olá!". Sem limite, o Início mostra "Sem limite definido".
- Contas que já existiam (como a da Bella) **não veem as boas-vindas** e mantêm tudo como está.

## [3.1.0] — 2026-12-17
### Visual: o meio termo entre delicado e elegante
- **Novo tema padrão "Rosé":** rosé poeirento, creme e marfim, com vinho no texto e um fio **dourado** de detalhe. O rosa antigo continua disponível como tema **"Menininha"**. Quem já usava o app é mudada para o Rosé uma única vez e pode voltar quando quiser.
- **Enfeites discretos (padrão):** sem laço grande no topo, sem corações espalhados, sem emoji no começo dos títulos, logo em letras espaçadas com fio dourado, título "Olá" sem itálico, cartões com cantos e sombras mais suaves, cartão de boas-vindas escondido.
- Opção **Enfeites: Românticos** em Configurações → Aparência, para voltar aos laços, corações e emojis.
- O título da aba do navegador perdeu o emoji.

### Adicionado: Meu Livro de Receitas (módulo 14)
- **Menu "Receitas":** Meu livro, O que tenho na geladeira?, Receitas prontas e Lista de compras.
- **Meu livro:** receitas com foto, categoria, tempo de preparo, dificuldade, rendimento, **ingredientes com quantidade**, **modo de preparo em passos numerados**, avaliação ★, favoritas ♥ e anotações. Tela de leitura com ingredientes que você vai marcando enquanto cozinha.
- **Busca por nome ou ingrediente** (também nas listas de ingredientes) e **filtros de tempo** (até 15 min, 30 min, 1 h, mais de 1 h) e **dificuldade**, além das categorias.
- **O que tenho na geladeira?:** você informa os ingredientes (digitando ou tocando nas sugestões) e recebe receitas do seu livro e do catálogo, ordenadas pelas que exigem menos compras. Entende plural ("ovos"), sinônimos ("espaguete" = macarrão) e produtos compostos (leite ≠ leite condensado). Modos: posso fazer agora, faltam até 2, qualquer uma. Opção de já ter sal, água, óleo e pimenta. Botão "🛒 O que falta".
- **Receitas prontas:** catálogo embutido, em português, com 30 receitas clássicas. Funciona sem internet e sem enviar nada para fora. Toque para ler e salve no seu livro.
- **Lista de compras:** itens com quantidade, setor e origem, marcar comprados, limpar comprados e **integração**: botão "Lista de compras" em qualquer receita e "O que falta" na geladeira (sem duplicar itens).
- Planejamento de API externa: não necessária por ora. Uma receita online (ex.: TheMealDB, em inglês) fica como etapa futura opcional.

### Corrigido
- Ao gravar a migração do visual durante a abertura, o app podia travar. A gravação agora acontece no fim da abertura.

## [3.0.0] — 2026-12-17
### Adicionado: 13 novos espaços (23 cadastros), todos com adicionar, editar, excluir e salvamento
Um **motor único de cadastros** (busca, filtros por categoria, cartões ou lista, editor, fotos, listas internas) alimenta todos os módulos, com o mesmo visual do app. Nada do que já existia foi alterado.

- **Estilo & Closet** (menu novo): Closet virtual (peças com foto e categorias), Looks (montagem com as peças do closet, em colagem), Wishlist de beleza (foto, preço, link, prioridade, comprado), Meus perfumes (foto, marca, família olfativa, avaliação ★, favoritos) e Quero experimentar.
- **Beleza & Autocuidado:** **Calendário de beleza** com grade do mês, repetição (semanal, quinzenal, mensal…), "Feito ✓" que avança para a próxima data e **histórico**.
- **Financeiro:** **Compras** (loja, produto, valor, data, status Aguardando/Enviado/Entregue/Devolvido, prazo e motivo de troca ou devolução, total do mês).
- **Organização:** **Documentos** (categoria, vencimento, onde está guardado), **Datas especiais** (repetem todo ano), **Presentes** (ideia, comprado, embrulhado, entregue) e **Viagens** (roteiro, checklist da mala, documentos necessários, orçamento com total, lugares a visitar).
- **Meu Diário:** **Memórias** (foto, data, agrupadas por mês e ano), **Pequenas coisas da vida** (elogios, momentos felizes, conquistas, gratidão, coisas boas do dia) e **Cartas ao eu do futuro** (ficam lacradas 🔒 até a data escolhida).
- **Date With Myself** (antes "Filmes & Lugares"): **Passeios**, **Ideias de programas**, **Experiências** (com foto), além de Lugares e Filmes e séries que já existiam.
- **Inspirações** (menu novo): **mural em colunas** com painéis personalizados (Looks, Decoração, Cabelo, Viagens, Maquiagem, Lifestyle e os que você criar). Fotos por upload, **colar (Ctrl+V)**, **arrastar e soltar** ou endereço de imagem (https). Favoritos, busca e tela cheia com notas.
- **Metas & Futuro:** **Meu futuro** (metas acadêmicas e profissionais com progresso), **Cursos**, **Faculdades e carreiras** (com interesse ★), **Plano de carreira** (etapas) e **Conquistas**.
- **Lembretes** no Início: documentos a vencer, datas especiais, cuidados de beleza, viagens, presentes, prazo de troca e cartas prontas para abrir.

### Como as fotos são guardadas
- Cada foto é reduzida (640 px) e guardada como um item separado na conta. Os módulos com foto são **baixados só ao abrir**, e a sincronização principal não carrega fotos. As fotos esperam no aparelho só enquanto não sobem, e depois liberam o espaço.
- Limite de 150 itens por módulo. Backup e restauração incluem todos os módulos e fotos. "Apagar todos os meus dados" também apaga as fotos.

### Alterado
- Menu: novo item **Estilo & Closet** e **Inspirações**; **Date With Myself** e **Metas & Futuro** substituem os nomes antigos. Abas internas rolam para o lado no celular.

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
