# SharedLootBoxes-Dozamigos

Mod de caixas de recompensa compartilhadas no coop (até 4 jogadores) para o Brotato 1.2.0.4 (Primal Dread) e Mod Loader 6.3.0.

Quando um jogador pega uma caixa comum ou lendária, cada outro jogador também recebe uma cópia. A cura e os efeitos de quem pegou a caixa ficam com essa pessoa. O jogo processa a coleta primeiro, então caixas de escavação, frutas da DLC e os desafios de caixa continuam valendo.

Com o [Oudstand ModOptions](https://steamcommunity.com/sharedfiles/filedetails/?id=3598984651), a seção segue o idioma do jogo: inglês, espanhol, português brasileiro e russo. Em português:

- Lista: **Loot Boxes**
- Título: **Compartilhamento de Caixas de Recompensa**
- Interruptor: **Compartilhar caixas**, ligado por padrão
- Descrição: Cada jogador recebe uma cópia de cada caixa de recompensa comum e lendária.

A mesma descrição aparece na listagem de mods do jogo, no idioma atual.

| | Inglês | Espanhol | Russo |
|---|---|---|---|
| Lista | Loot Boxes | Cajas de botín | Ящики с добычей |
| Título | Reward Box Sharing | Cajas de recompensa compartidas | Общие ящики с наградой |

Base: **Shared Loot Boxes** de *qwertz*, refeito para a 1.2.0.4.

## Estrutura

O mod mora em `mods-unpacked/` (obrigatório pro zip do Mod Loader):

```text
mods-unpacked/
  Dozamigos-DozamigosSharedLootBoxes/
    manifest.json
    mod_main.gd
    extensions/main.gd
    extensions/mod_info_container.gd
    translations/SharedLootBoxes.csv
```

## Zip

O Godot desta versão ignora zip feito com `tar -a`. Gera com Python, na raiz do repo:

```powershell
python -c "import os,zipfile; z=zipfile.ZipFile('SharedLootBoxes-Dozamigos.zip','w',zipfile.ZIP_DEFLATED); [z.write(os.path.join(d,f), os.path.join(d,f).replace(chr(92),'/')) for d,ds,fs in os.walk('mods-unpacked') for f in fs]; z.close()"
```

O primeiro nível do arquivo tem que ser `mods-unpacked/`.

`pack.py` gera o mesmo zip e copia para a pasta da Oficina do Dozamigos Item Transfer, que é de onde esta instalação do jogo lê o mod.

## Onde o jogo lê

O Mod Loader 6.3.0 desta build não varre `Brotato/mods`. Ele só abre `.zip` de um item inscrito na Oficina:

```text
steamapps/workshop/content/1942280/<id do item>/
```

Copia o zip para essa pasta e abre o Brotato de novo. A leitura acontece só na inicialização.

## Logs

`%APPDATA%\Brotato\logs\godot.log`

Procura por:

- `SUCCESS ModLoader:File: ... Shared Loot Boxes.zip loaded.`
- `INFO Dozamigos-DozamigosSharedLootBoxes: Ready`
- `Installing script extension: res://main.gd <- res://mods-unpacked/Dozamigos-DozamigosSharedLootBoxes/extensions/main.gd`
- `ModOptions: Mod 'DozamigosSharedLootBoxes' registered successfully`

## Opção no ModOptions

O interruptor aparece na aba Mods quando o Oudstand ModOptions está carregado. O título da lista e o título acima do interruptor são textos separados, e os dois seguem o idioma do jogo.
