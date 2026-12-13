# Changelog

## 2.14.0 · 2026-12-13

- Configurações: Carregar ao abrir aplica um save escolhido sempre que o script abre, disparando os callbacks; a escolha fica em autoload.json e é limpa ao excluir o save.
- API: SetAutoLoadConfig, GetAutoLoadConfig, ApplyAutoLoad, AutoLoadedConfig e opção AutoLoad; Storage próprio com GetAutoLoad/SetAutoLoad opcionais.
- Visual retrô moderno: pressão estilo Win98, realce ao passar o mouse nos controles, marcador animado nas seções, indicador elástico nas abas, entrada de página fluida e brilho em pixel no título.
- Modern=false e SetModern mantêm o visual clássico; efeitos seguem tema e preferências de movimento.
- Correção: no Dropdown, clicar nas últimas opções não selecionava e fechava a lista quando a posição do mouse vinha deslocada (faixa superior do Roblox). O fechamento por clique fora agora espera os eventos da própria lista.

## 2.13.0 · 2026-11-01

- Central de Ideias: cabeçalho com faixa e ícone em bloco; cartões de categoria com ícone em bloco, borda de destaque, faixa superior animada e ✓ no selecionado.
- Etapas numeradas (Mensagem, Diagnóstico, Revisar) com ✓ nas concluídas, trilho de progresso, botão Revisar envio primário e transição suave entre etapas.
- Barra de caracteres sob a mensagem e painel de confirmação após entrega confirmada, com Escrever outra.
- Script Hub: pílulas de status coloridas, selo AQUI no jogo da sessão e luz de status no painel de execução.
- Nenhuma API, opção ou ID alterado; cores do tema com ajuste de contraste; ilustrações novas em docs/.

## 2.12.0 · 2026-11-01

- Nova tela de boot padrão ao abrir a janela: emblema pixel que cresce, título digitado, log com [ OK ], barra de 24 blocos com percentual, cursor, varredura CRT e saída que fecha como monitor antigo.
- Duração padrão de 2 s (`Duration` .6–8), `Title`, `Subtitle`, `Message`, até 8 `Steps`, `Skippable` e `OnComplete(skipped)`; clique, Enter, Espaço ou Esc pulam. `window:ShowBootScreen`/`GetBootScreen`.
- `Style="Card"` preserva o carregamento anterior; Reduced Motion sem pedido explícito não mostra boot. O script nunca espera pela animação; timers pertencem ao escopo do boot.
- Imagens da documentação regeneradas com a versão atual por `tools/build_docs_images.py`, mais as novas `boot-screen.png` e `refined-controls.png`.

## 2.11.0 · 2026-11-01

- Novos componentes: AddSegmented (indicador deslizante), AddRangeSlider (dois polos, MinGap), AddNumber (-/+, digitação, repetição ao segurar), AddCallout (Info/Tip/Success/Warning/Danger, altura automática) e AddCodeBlock (números de linha, Copiar).
- Animador central com curvas por transição: abertura CRT, escala elástica, pulso de clique nos botões, check com salto e marcadores de seleção elásticos.
- Notificações com barra de tempo restante em duração real; `Timer=false` oculta.
- Reduced Motion, Subtle/Off e `Animated=false` continuam valendo; áreas clicáveis não se movem.
- Novos tipos em perfis, busca, temas, RegisterComponent e CreateForm. Validação antes do registro evita Ids órfãos. API 2 e bootstrap permanente mantidos.

## 2.10.0 · 2026-10-28

- Novidades passa a ser somente histórico por origem, sem notificações, contagem, etiquetas ou marcação de leitura; perfis antigos não reativam avisos.
- Central de Ideias recebe interface própria padrão com categorias, etapas Mensagem/Diagnóstico/Revisar, contexto e ações alinhadas, responsivas e traduzidas.
- Revisão mostra a mensagem completa e o diagnóstico preparado; prévia do diagnóstico permanece somente leitura após atualizações.
- Layout Classic opcional, handles e transporte existentes preservados; navegação/foco não envia relatos nem coleta logs.
- Regressões de telas pequenas, escalas, temas, perfis, cancelamento, foco, limpeza e reexecução. API 2 e bootstrap permanente mantidos.

## 2.9.0 · 2026-10-27

- Área Novidades em todas as janelas, com histórico oficial da RetroBox e updates opcionais do script em fontes separadas.
- Marcação de leitura por conteúdo, idioma PT/EN e persistência no perfil; conteúdo oficial não aceita substituição pela API pública.
- Diagnóstico opcional na Central de Ideias: erro colado, código/tag, reprodução e seleção de registros disponíveis.
- Captura de console explícita e limitada, prévia, cópia e remoção de padrões reconhecidos de segredo; anexos não entram nos perfis.
- Limites do embed conferidos antes do envio, preservação de rascunho e encerramento seguro de captura e respostas tardias.

## 2.8.0 · 2026-10-27

- Central de Ideias opt-in e independente do Script Hub, com categorias, formulário, prévia e PT/EN.
- Jogo atual ou outro por ID/link; nome automático, identidade real e avatar HTTPS opcional.
- Webhook Discord ou transporte customizado, confirmação, limites e duplicatas; nenhum envio na abertura.
- Falhas e timeout mantêm o texto; respostas tardias não alteram GUI nova. Rascunho/credencial fora dos perfis.
- Regressões de comunicação, idioma, ciclo de vida e layouts. API 2, bootstrap, Designer e releases anteriores preservados.

## 2.7.0 · 2026-10-26

- Acabamento compartilhado: entrada coordenada de textos nas páginas, tela de preparação opcional, skeletons nativos e SetLoading para controles comuns.
- RGB opt-in para títulos, descrições, valores e botões; contraste contextual, preferências de movimento e agendador compartilhado com ColorPickers.
- Perfil independente de aparência por Hub, preset Launcher, botão Tema e editor de cores; snapshots persistentes e importação atômica.
- Capas e metadados com placeholders, falha observável e fade de imagem; menus, tooltips e ícones acompanham a paleta local.
- Orçamentos de efeitos, encerramento seguro ao ocultar/destruir/reexecutar e regressões adicionais. API 2, consumidores, bootstrap, Designer e releases anteriores preservados.

## 2.6.0 · 2026-10-26

- Perfil observa LocalPlayer e Name/DisplayName/UserId, recupera inicialização tardia e confere identidade ao reabrir; avatar e tradução não bloqueiam nomes.
- Respostas de avatar antigas são invalidadas; observers e referências da interface são liberados na destruição.
- Feedback de botões, foco, seleção, abas, listas/cards, menus, tooltips, estatísticas, gráficos, Hub/HUD e etapas usam o animador central.
- Gráficos/StatCards animam por padrão; Animated=false desliga movimento por controle. Arraste suavizado passa a ser padrão, respeitando saves e acessibilidade.
- Geometria dos gráficos usa unidades lógicas, máscaras de progresso acompanham a transição e há orçamento de 96 segmentos animados por gráfico.
- Novas regressões de identidade/movimento e demonstração nativa com dados fictícios. API 2, bootstrap, Designer e releases anteriores preservados.

## 2.5.2 · 2026-10-21

- Ordenação do Hub usa a camada de ContextMenu já existente, fora de ancestrais com recorte; respeita a janela e abre para cima quando necessário.
- Botões do launcher reservam espaço pelo texto, fonte, escala e ícone reais; ações e filtros quebram em linhas quando necessário.
- Cabeçalhos tradicionais compartilham o cálculo de informação, fixação, Keybind integrado e controle principal, com altura responsiva.
- Remoção/recriação de ajuda e fixação não acumula deslocamentos; callbacks, captura de teclas, preferências e IDs preservados.
- Regressões de geometria/interação e compatibilidade com o Hub anexado. Sem redesign, mudança de API ou modificação dos consumidores.

## 2.5.1 · 2026-10-20

- Avaliação memoizada por expressão nos grafos nativos e na prévia, evitando recálculo exponencial de subexpressões compartilhadas.
- Cada leitura de entrada usa um cache novo, preservando mudanças de valores entre bindings e ações.
- Comparação de registros na prévia independe da ordem das chaves, como no runtime.
- Regressões com 28 operações compartilhadas e refresh; release 2.5.0 preservada por bytes.

## 2.5.0 · 2026-10-20

- Designer HTML offline com 21 componentes, Row, 22 blocos tipados, prévia, PT/EN, JSON e compilador Luau real.
- Localização automática por janela, dicionários, parâmetros, provider explícito e preferência em perfis.
- Formulários transacionais, componentes reutilizáveis, CardGrid com pool limitado e grafos sem ciclos.
- Diagnóstico de catálogo por download/compilação explícitos, sem executar o conteúdo.
- Fontes do editor, catálogo compartilhado, exemplos, testes Chromium e integração contínua.
- API 2, bootstrap, estrutura histórica, jogos/IDs dos consumidores e pins publicados preservados.

## 2.4.0 · 2026-10-20

- UniversalScripts nativo e separado de Games, com categoria, tag UNIVERSAL e nome/descrição/URL ou Callback.
- Id opcional, APIs de cadastro/edição/execução, perfis e ações independentes por categoria.
- Raw do Pastefy aceito por URL HTTPS; download apenas na execução, com progresso, erros e cancelamento cooperativo.
- Catálogos JSON continuam sem URL/código e atualizam universais de forma atômica por metadados/Actions locais.
- Preserva API 2, estrutura histórica, tema/PixelIcons, jogos e artefatos até 2.3.1.

## 2.3.1 · 2026-10-20 · migração da distribuição para ManoGustavo02

- Origem padrão do updater e bootstrap passam a ManoGustavo02/RetroBox.
- Guias e exemplos ativos apontam para a conta nova; estrutura histórica, API 2 e temas preservados.
- Nova release, sem reescrever os pins 2.0.0, 2.1.0, 2.2.0 e 2.3.0.
- README bilíngue, banner e badges locais, guias de contribuição/segurança, formulários e CI de validação.
- Canais Stable/Preview apontam para 2.3.1; resultados de publicação e acesso remoto ficam no relatório da release.

## 2.3.0 · 2026-10-19 · pacote local, publicação bloqueada

- Launcher padrão em CreateScriptHub, com catálogo, filtros, destaque, cards e barra fixa, compartilhado por todos os consumidores.
- FallbackName/Notes nativos, SetCatalogFilter/GetCatalogFilter e compatibilidade dos IDs/perfis/API 2.
- Temas, idioma, contraste dos cards, buscas/foco, detalhes completos e status de teleporte integrados.
- Limpeza de Hold evita render em toggle/PixelIcon já destruído durante sinais diferidos.
- Novo exemplo e regressões específicas de hubs genéricos e integração do consumidor.
- GitHub retornou 403 de conta suspensa; este pacote não foi publicado.

## 2.2.0 · 2026-10-19

- Mini HUD com States compartilhados, valores/progresso/timers/status, arraste/trava, escala/opacidade, recolhimento e layout em perfis.
- Fixar/Soltar de StatCard, Progress, ProgressChart, Label e Stepper; valores silenciosos e cleanup do controle preservados.
- Barra compacta reutiliza FloatingButton e Press/Toggle/Hold, disabled/busy e liberação ao perder foco.
- AddPreview com imagem/modelo clonado/WorldModel, câmera própria, zoom/rotação, Apply/Cancel, animações opcionais e renderer com scope.
- AddStepper acompanha progressos/resultados de RunAction, com transições manuais e resumo fixável.
- 32 regressões específicas e quatro exemplos novos; distribuição e bootstrap API 2 preservados.

## 2.1.0

- PixelIcon separa observação de Destroying da destruição explícita, com limpeza idempotente e soltura de referências, sem pcall de supressão.
- Smart Game Metadata no Hub atual: campos manuais preservados, consulta assíncrona, provider opcional, cache/limite/deduplicação e integração com catálogos.
- Profiler por tarefa/ação no Runtime Inspector existente, com tempos, contadores, espera instrumentada, histórico limitado e aviso de intervalo excedido.
- Session Snapshots opcionais de States registrados, validados e independentes dos perfis.
- CreateIntegration e cinco exemplos novos, incluindo operação cancelável de seis etapas.
- API 2 e bootstrap permanente preservados; releases anteriores continuam imutáveis.

## 2.0.0

- Bootstrap permanente de API 2; Stable/Preview/Pinned, SemVer, compatibilidade, SHA-256, cache opcional e rollback com histórico imutável.
- Código do Hub por módulos Version/Start/LoadHub e catálogo JSON por CatalogUpdate/Actions, com origens explícitas e atualizações independentes.
- Script Hub nativo com imagem ampla, sem rótulo Miniatura, listas adaptativas, seleção por jogo, um Executar script, cancelamento/feedback e panes responsivos.
- Busca global passa a navegar ao pane correto; APIs, IDs/perfis, temas, ícones e componentes anteriores preservados.
- Guias, migração, prompt completo, 24 exemplos, builders e verificação de distribuição. 256 testes de lógica e 2 de pipeline aprovados.


## 1.9.0 · 2026-10-13

- Command Palette: seção interna com estado de visibilidade, linhas ativáveis por clique/toque, níveis de GUI corretos, captura estável de abas, foco/scroll após layout, tratamento de alvos removidos e feedback da ação real.
- Theme Studio: botão de fechamento, retorno à aba anterior, remoção do tab temporário e ciclo reabrível; alterações não salvas oferecem Save/Discard/Cancel. Catálogo preservado em fechamento normal e perfis anteriores compatíveis.
- Script Hub opcional: cadastro dinâmico, pesquisa e ordenação, miniaturas oficiais com cache/fallback, scripts/callbacks/metadados, Play por entrada, grupos exclusivos, cancelamento, favoritos e seleção por flags.
- AutoDetectGame prioriza PlaceId exato e usa UniverseId somente como correspondência secundária; seleção não dispara scripts nem teleportes.
- Teleporte explícito com confirmação, PlaceId, adapter de desenvolvedor e compatibilidade cliente legada, erros síncronos/assíncronos e timeout sem alegar chegada.
- Contrato permanente de distribuição por HTTP/loadstring; loader com verificação de capacidades/versão, testes sem funções de arquivo e validator do prompt.
- Novos guias, dois exemplos e regressões da navegação/hub/distribuição; 221 testes e 19 exemplos no simulador. Renderização/input/assets/teleporte reais permanecem pendentes.

## 1.8.0 · 2026-10-13

- Seis temas oficiais: Hacker, Dracula, Nord, Sakura, Ocean e Amber; doze paletas no total. Tokens completos de superfícies, tinta, relevos, destaque e estados.
- Integração com Configurações, perfis e Theme Studio, preservando as paletas oficiais e o esquema dos saves.
- Galeria com widgets reais e dados simulados; prévias de cores e guia de uso.
- Regressões de contraste nos mesmos componentes, restauração via UI/save/load e variações editáveis dos novos temas.
- Versão, documentação, pacote e prompt atualizados. Conferência em executor Roblox real segue pendente.

## 1.7.0 · 2026-10-13

- Registro de estilos com ownership explícito; propriedades de binding combinadas; fundos repintados antes de resolver texto relativo à superfície. Corrige cards/gráficos presos nas cores anteriores. Contraste sRGB contextual, percentuais com duas regiões de tinta e atualização sem recriar widgets.
- Dropdown mantém hover e corrige moldura afetada por padding; linhas descartadas liberam eventos. Terminal exercitado pela seleção, troca e restauração de perfil.
- DeleteConfig, Delete no storage adapter e delfile opcional; confirmação na UI, lista atualizada, falhas preservadas/reportadas e AutoSave do perfil excluído interrompido.
- Description System 2.0 com preferência global/per-component, medição/refluxo e layout compacto; Tooltip System 2.0 com regiões compartilhadas, botão de informação, toque, atraso .2 s e preferências persistentes.
- Escala de texto independente, foco visível e teclado.
- AddVirtualList e AddDataTable com pool limitado, busca/filtros/seleção, ordenação, scroll horizontal e atualizações de dados sem reconstruir linhas; AddTreeView com hierarquia, ícones, expansão, busca e teclado.
- ContextMenu com ações, disabled/separadores/submenus, limites, confirmação e ownership comum de overlays.
- CreateDashboard reutiliza cards/gráficos, grid responsiva, ordem, span/altura e editor opcional; só layout acompanha o perfil.
- Theme Studio com preview real, paletas locais protegidas, edição/restauração/duplicação/exclusão, JSON e catálogo no save. LoadThemeCatalog não aplica flags do script.
- Runtime Inspector opt-in com status/grupos/recursos/diagnósticos, filtros/detalhes/cópia e cancelamento confirmado apenas quando AllowCancel=true.
- Command Palette (F4 configurável), busca/navegação existente e comandos registrados via RunAction, com disponibilidade/confirm.
- Appearance.Advanced guarda preferências/catálogos/layouts; validação antes do lote, Schema=1 e ConfigVersion independente preservados. API 1.6 mantida.
- Sete exemplos novos, smoke ampliado, guia avançado e regressões de contraste/lifetime/dados/perfis. Conferência real de renderização/input no executor permanece pendente.

## 1.6.0 · 2026-10-12

- AwaitAction, handle:Await e ctx:AwaitAction por evento, com resultado original, falha, timeout, cancelamento separado da espera/ação e proteção contra corrida/deadlock. OnCancel e timers/observadores com limpeza; máximo 256 esperas por janela.
- CreateTask aceita Group/Policy e usa os mesmos grupos de RunAction. Uma iteração por tarefa, intervalo após conclusão, fila cancelável e políticas Queue/Ignore/Reject/Replace sem outro mutex.
- Task.Status somente leitura, GetStatus/Subscribe, solicitação/execução efetiva, fases, prazo monotônico, resultado/erro e motivo de parada. Remaining é calculado sem notificações por frame.
- Toggle:BindTask opcional e bidirecional, sincronização de falhas/paradas/restarts, política de intenção após parada e limpeza ao desfazer a ligação.
- ConfigVersion independente por script, RegisterMigration/SetConfigVersion e migrações sequenciais antes da validação/aplicação em lote. Originais preservados em falha; UnknownFlags Ignore/Preserve/Reject e dados desconhecidos limitados.
- Launcher UI arrastável pelo corpo ou pela barra :: com mouse/toque, limiar de clique, posição persistente, clamp após resize e Reset.
- Hide/Show e minimizar/restaurar preservam aba, Configurações e rolagem. Body estrutural oculta lupa e conteúdo imediatamente ao recolher, inclusive durante animação.
- Arraste manual calcula o delta na posição local da âncora, sem misturar AbsolutePosition/inset. Não salta, não faz relayout por movimento nem deixa inércia. SmoothDragging continua aceito para reposicionamento gerenciado, padrão false.
- Padding horizontal central de 12 px em campos editáveis/dropdowns, respeitando ícones/setas e alinhamentos próprios.
- Guia de integração, exemplo com inventário/saldo simulados, dashboard e smoke atualizados. 151 testes locais e nove exemplos passaram; conferência visual/entrada no executor real permanece pendente.

## 1.5.0 · 2026-10-12

- ColorPicker separa HEX à esquerda e amostra à direita, preservando título externo, flags, campos e RGB.
- Arraste suavizado por delta de frame sem relayout por movimento; offset de mouse/toque preservado, limites e preferência de resposta. Minimizar/restaurar preserva a posição do cabeçalho.
- Scopes de recursos com limpeza única, reversa e protegida, ownership de janela/controle e políticas opt-in de Hide/Disable/False. Ocultar/minimizar mantém trabalho ativo por padrão.
- Tarefas periódicas idempotentes, sem sobreposição mesmo com yield, reinício cooperativo, tratamento de erros e Stop All.
- Ações canceláveis, progresso/status/resultado, grupos Ignore/Reject/Queue/Replace e integração com botões. Replace espera o worker anterior devolver o controle.
- Estados observáveis e derivados, bindings bidirecionais e condições All/Any/Not com explicação de indisponibilidade. SetFlags valida o lote antes de aplicar e os observadores recebem todas as flags juntas; load/reset usam o mesmo agrupamento.
- StatCard com valor/unidade/subtítulo/tendência/status/formatos e sparkline; gráficos Line/Bar/Progress/Sparkline nativos, história limitada, escala automática/manual, labels/grid/legenda e pooling/throttle de desenho.
- Animador central cancela conflitos e limpa tweens; abertura/ocultação, componentes, seções recolhíveis, avisos e modais. ReducedMotion respeitado; preferências de animação/arraste salvas em Schema=1, com perfis antigos compatíveis.
- Diagnósticos limitados a 64 erros, Debug com traceback/estado, avisos repetidos limitados, OnError e adaptador opcional de callbacks sem dependência de executor específico.
- Guia de runtime, dashboard simulado, smoke ampliado, conceito visual atualizado e documentação. 120 testes de lógica e oito exemplos passaram; validação visual e de executor real permanece pendente.

## 1.4.0 · 2026-10-11

- Identidade visual em pixel art: símbolo de caixa, detalhes estáticos e 46 ícones embutidos que acompanham as paletas.
- Icon por nome em janela, abas, categorias, controles, notificações e diálogos; SetIcon em janela/aba/categoria/controle e SetTitle em abas.
- Ícones padrão na busca, engrenagem, ações da janela, checkbox/dropdown, notificações e diálogos. Textos/emojis e IDs de imagens continuam aceitos; SetIcon(nil/false) remove.
- GetIconNames, GetIcon e RegisterIcon para consultar o catálogo e registrar desenhos próprios; validação antes da alteração e atualização dos desenhos montados.
- PixelIcons e PixelDecorations em Aparência, com API, persistência em saves e Reset. Saves anteriores sem esses campos continuam aceitos; ícones explícitos do dev permanecem visíveis.
- Renderização por Frames agrupados horizontalmente, sem assets remotos para o catálogo, loops de animação ou eventos por pixel. Limpeza ao trocar desenhos e destruir a GUI.
- Catálogo PNG, 46 SVGs para design, novo símbolo, conceito atualizado, guia de ícones e exemplo navegável. Dez testes novos; 82 testes locais e sete exemplos passaram. Conferência em executor real permanece pendente.

## 1.3.0 · 2026-10-11

- Aba Configurações automática e engrenagem que a seleciona, com saves de nomes livres, lista persistente e confirmação de sobrescrita.
- Índice de nomes para listar saves em outra execução sem exigir listfiles; enumeração opcional de arquivos antigos e Storage.List para adaptadores próprios.
- Keybind com teclado e Mouse 1/2/3; seletor ao lado do toggle e valores preservados nos perfis.
- Linhas de controles combinados, que se empilham em telas estreitas.
- Atalhos flutuantes ligados a Toggle/Button/Keybind, com arraste separado da ação, Hold e aparência/posições salvas.
- Busca com resultados navegáveis, seleção por setas/Enter e destaque do controle, sem executar sua função.
- Diálogos/confirmacões retrô, estado de execução e feedback opcional de sucesso/erro em botões.
- X passa a ocultar por padrão; DestroyOnClose=true mantém destruição. RightShift continua como padrão; botão de reabrir configurável e arrastável.
- Holds e eventos antigos são encerrados antes de carregar/restaurar. Toque longo para ler ajuda não ativa o toggle.
- 72 testes locais e seis exemplos passaram. Renderização e entradas na engine real seguem pendentes.

## 1.2.0 · 2026-10-11

- Tooltip opcional em todos os controles, com texto simples ou título, atraso e largura próprios; `Tip` é um alias.
- Dicas com visual do tema, quebra de linhas, posição limitada à tela e um painel compartilhado por janela.
- Abertura por hover no mouse ou toque longo no título/descrição; ler a dica não chama callbacks.
- SetTooltip/SetTip, GetTooltip, ShowTooltip e HideTooltip para controle por código.
- Cancelamento ao mudar abas, buscar, abrir configurações, arrastar, ocultar ou destruir; limpeza de eventos e tarefas pendentes.
- Exemplo de tooltips, API documentada e oito testes novos; 49 testes locais e cinco exemplos passaram.
- Loader, documentação e exemplos apontam para o raw existente de ManoGustavo0/RetroBox.
- Conferência visual e dos eventos na engine real permanece pendente.

## 1.1.0 · 2026-10-11

- Fluxo principal por GitHub raw + loadstring para executores.
- Exemplos independentes de instalação no Studio.
- Montagem automática da GUI por gethui, CoreGui e PlayerGui, com fallback de permissão.
- Arquivos JSON automáticos, ConfigFolder, FileStorage e diagnóstico de capacidades.
- Loader com mensagens de erro e guia de publicação no GitHub.
- 41 testes locais, incluindo HTTP, arquivos, recriação da janela e quatro exemplos.
- Teste da engine adaptado ao executor; modelo Studio e projeto Rojo removidos do pacote atual.

## 1.0.0 · 2026-10-11

- Primeira implementação independente em Luau.
- Identidade retrô, seis paletas e temas personalizados.
- Perfil automático do LocalPlayer e painel de personalização.
- Controles, abas, categorias, colunas e busca.
- HSV/RGB/HEX, opacidade e atualização compartilhada.
- Atalhos, configurações, integração Storage e ciclo de vida.
- Exemplos, documentação, modelo de demonstração e testes.
