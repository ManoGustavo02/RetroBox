# RetroBox 2.14.0 — Carregar ao abrir e visual retrô moderno

## Comportamento

[Configurações](AUTOLOAD.md) ganha **Carregar ao abrir**: o jogador escolhe um save e ele é aplicado automaticamente sempre que o script abrir, disparando os callbacks para ligar as funções salvas. A escolha fica em `autoload.json`, ao lado dos saves, e é limpa quando o save é excluído. Scripts têm `SetAutoLoadConfig`, `GetAutoLoadConfig`, `ApplyAutoLoad` e a opção `AutoLoad`.

O visual recebe um acabamento moderno sem perder a identidade: pressão estilo Win98 nos botões, realce ao passar o mouse nos controles, marcador animado nos cabeçalhos de seção, indicador elástico nas abas, entrada de página mais fluida e brilho em pixel na barra de título. `Modern=false` mantém o visual clássico.

![Carregar ao abrir](autoload-modern.png)

## Correção do Dropdown

Clicar nas últimas opções de um Dropdown aberto não selecionava e fechava a lista; era preciso rolar a lista para cima para conseguir. Causa: o "clique fora" comparava `GetMouseLocation` com `AbsolutePosition`/`AbsoluteSize`, e em alguns executores/contêineres essas coordenadas ficam deslocadas pela faixa superior do Roblox, então a parte de baixo da lista parecia "fora" e ela fechava no aperto do botão, antes do `Activated` da opção. Agora a caixa, o campo de busca, a área de rolagem e cada opção registram o próprio clique, e o fechamento só acontece no frame seguinte se nenhum deles recebeu aquele clique. Cliques realmente fora continuam fechando a lista.

## Compatibilidade

API 2 e bootstrap inalterados. Perfis existentes continuam válidos; o marcador é um arquivo separado e não entra no JSON exportado. Sem armazenamento em arquivo, nada é aplicado ao abrir. Os efeitos novos respeitam Reduced Motion e `Animations`.

## Arquivos

- `src/AutoLoad.lua` e `src/ModernRetro.lua` (bloco `RETRO214 AUTOLOAD AND MODERN RETRO`).
- `tests/autoload-modern.lua` (5 regressões), `examples/autoload-modern.lua`, ilustração `docs/autoload-modern.png`.
- Release imutável `dist/releases/2.14.0`, aliases Stable/Preview, Novidades, imagens regeneradas e prompt `docs/Prompt-RetroBox-IA-v2.14.0.md`.

## Verificação

[Validação](VALIDATION.md). Arquivos do executor, tempo, tweens e geometria são simulados; não há renderer Roblox neste ambiente.
