# Carregar ao abrir e visual retrô moderno · RetroBox 2.14 / API 2

![Carregar ao abrir](autoload-modern.png)

[Exemplo](../examples/autoload-modern.lua) · [Release](RELEASE-2.14.md) · [API](API.md)

## Carregar ao abrir

Em **Configurações**, salve uma configuração, selecione-a em **Saves disponíveis** e ative **Carregar ao abrir**. Na próxima vez que o script abrir, esse save é aplicado sozinho: os controles recebem os valores salvos e **os callbacks rodam**, então as funções salvas ligam como se o jogador tivesse ativado cada uma. Uma notificação “Configuração aplicada” confirma o nome do save.

- O interruptor vale para o save selecionado; desligá-lo faz nenhum save ser aplicado ao abrir.
- A escolha fica gravada no arquivo `autoload.json`, na mesma pasta dos saves (`ConfigFolder`). Excluir o save também limpa a escolha.
- Precisa de um executor que salve arquivos (`readfile`, `writefile`, `makefolder`). Sem isso, os saves só existem durante a execução e o interruptor aparece desativado com a explicação.
- O carregamento acontece logo depois que o script termina de criar as abas e os controles (no frame seguinte ao `CreateWindow`), porque o save precisa dos controles para aplicar os valores.

### API

| Membro | Descrição |
| --- | --- |
| `CreateWindow({AutoLoad = false})` | Não aplica automaticamente; use `ApplyAutoLoad` quando a interface estiver pronta (por exemplo, se o script cria controles depois de esperas). Padrão: `true`. |
| `window:SetAutoLoadConfig(name)` | Marca um save existente para abrir com o script; `nil`/`false` limpa. Retorna `ok, erro`. |
| `window:GetAutoLoadConfig()` | Nome marcado ou `nil` (com `"unsupported"` se o armazenamento não suporta). |
| `window:ApplyAutoLoad(options?)` | Aplica agora o save marcado, com as mesmas opções de `LoadConfig`. Retorna `ok, nome` ou `false, motivo` (`"none"` quando nada está marcado). |
| `window.AutoLoadedConfig` | Nome do save aplicado ao abrir nesta execução. |

Armazenamentos próprios (`Storage`) suportam o recurso se oferecerem `GetAutoLoad()` e `SetAutoLoad(name|nil)`.

## Visual retrô moderno

Mesmos bevels, pixels e paletas, com mais profundidade e movimento:

- **Pressão estilo Win98**: o relevo do botão inverte enquanto ele está pressionado.
- **Realce ao passar o mouse** atrás de Toggle, Slider, Dropdown, Input, Keybind, ColorPicker, Segmented, RangeSlider e Number (por baixo do texto, sem mudar a área clicável).
- **Cabeçalhos de seção** com marcador de destaque que cresce ao abrir a aba e ícone na cor de destaque.
- **Abas** com indicador lateral elástico e entrada de página mais fluida.
- **Brilho em pixel** (faixas pontilhadas) atravessando a barra de título ao abrir a janela.

Tudo segue o tema e as preferências de movimento (Reduced Motion, intensidade Discreta/Desativada). `CreateWindow({Modern = false})` ou `window:SetModern(false)` mantêm o visual clássico; `window:GetModern()` informa o estado.

Também nesta versão: as últimas opções de um Dropdown aberto voltam a ser selecionáveis sem rolar a lista (detalhes no [relatório](RELEASE-2.14.md)).

Os testes usam arquivos, tempo e tweens simulados; confira o resultado no executor.
