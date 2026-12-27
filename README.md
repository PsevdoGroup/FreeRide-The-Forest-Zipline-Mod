# FreeRide — The Forest Zipline Mod

**FreeRide is a free zipline mod for the original The Forest (2018), Windows PC.** Build longer ground and tree ziplines without the standard 470-unit length limit, ride uphill, and send logs back up the rope. Supports single-player gameplay and experimental private co-op.

**Official website:** [English](https://psevdogroup.github.io/FreeRide-The-Forest-Zipline-Mod/) · [Русская версия](https://psevdogroup.github.io/FreeRide-The-Forest-Zipline-Mod/ru/) · [PsevdoGroup projects](https://psevdogroup.github.io/en/)

**README:** [English](#features) · [Русский](#freeride--мод-на-тросы-и-зиплайны-для-the-forest)

**[Download FreeRide 1.0.1.1 — All-in-One ZIP](https://github.com/PsevdoGroup/FreeRide-The-Forest-Zipline-Mod/releases/download/v1.0.1.1-preview1/FreeRide_1.0.1.1_Coop_ThreePlayer_AllInOne_x64.zip)** · [Release notes](https://github.com/PsevdoGroup/FreeRide-The-Forest-Zipline-Mod/releases/tag/v1.0.1.1-preview1) · [All versions](https://github.com/PsevdoGroup/FreeRide-The-Forest-Zipline-Mod/releases)

> Current release: **1.0.1.1 Preview 1**. A three-player session on the preceding build confirmed client uphill travel (up to 783.8 m) and uphill log arrival (397.6 m). The current build includes an experimental fix for long zipline construction from the second endpoint; that fix and full co-op stability still require testing. Use a separate private world until testing is complete.

## Features

- **Unlimited zipline length:** removes the game's standard length limit for ground and tree ziplines. Terrain, game physics, and available resources still impose practical limits.
- **Smart Rope Cost:** one rope per seven original rope units, rounded up, with a maximum of 12 ropes for new ground and tree ziplines. Inventory capacity and other building recipes remain unchanged.
- **Experimental long zipline construction fix:** adjusts network priority near the second endpoint of unfinished ziplines without increasing the global network distance. Multiplayer verification is pending.
- **Bidirectional zipline travel:** descend using normal game controls; ride uphill with the configurable shortcut near the lower end.
- **Uphill log transportation:** send one carried log up the zipline.
- **Configurable controls:** NumPad 5 by default; choose another keyboard key if your keyboard has no numpad.
- **Performance optimization:** adaptive preview updates for longer ropes.
- **Experimental multiplayer:** designed for a listen host and two friends. Dedicated servers are not supported.
- **All-in-One installer:** installs compatible BepInEx when absent and preserves existing compatible loader settings and other plugins.

## Installation on Steam

1. Close The Forest.
2. [Download the All-in-One ZIP](https://github.com/PsevdoGroup/FreeRide-The-Forest-Zipline-Mod/releases/download/v1.0.1.1-preview1/FreeRide_1.0.1.1_Coop_ThreePlayer_AllInOne_x64.zip) and extract the entire archive to a normal folder.
3. Run `Install-FreeRide.bat` and approve the administrator prompt.
4. If prompted, select your game folder containing `TheForest.exe`.
5. Launch the game after `INSTALL OK`.

Requires the original, unmodified **The Forest 1.11b (Windows x64)** and **BepInEx 5.4.23.5** (included in the installer when needed). Not for Sons of the Forest. GIROY and ModAPI are not required. Install the exact same updated build on all co-op PCs; the version number has not changed.

## Change the uphill key

Launch the updated game once, close it, then open `BepInEx/config/giroy.freeride.cfg` inside your game folder:

```ini
[Controls]
UpwardKey = Keypad5
```

Replace `Keypad5` with `F6`, `Alpha5` or another supported Unity KeyCode. Restart the game. Each player can choose their own key. Optional settings include hints, preview diagnostics and single-player speed caps.

## Frequently asked questions

**Can I build a longer zipline in The Forest?** FreeRide removes the standard length restriction; extremely long ropes may still affect performance.

**How do I go up a zipline or transport logs uphill?** Approach the lower end of a built rope and press the configured key. Carrying logs sends one log instead of the player.

**Is the mod free and does it work without ModAPI?** Yes. The standalone package is free to download and uses BepInEx.

**How much rope does a zipline require?** Smart Rope Cost rounds the original cost up to one rope per seven original units and caps the result at 12. Finish or cancel unfinished blueprints before switching builds.

**Does it work in multiplayer?** Client travel and log transport have been observed in a private three-player session on the preceding build. The latest long-construction fix remains experimental; every player must use the same updated build. Dedicated servers are unsupported.

**How do I uninstall or roll back?** Close the game and run `Uninstall-FreeRide.bat` from the extracted package. BepInEx is kept for other mods. Previous builds are available under [Releases](https://github.com/PsevdoGroup/FreeRide-The-Forest-Zipline-Mod/releases).

---

## FreeRide — мод на тросы и зиплайны для The Forest

**[Официальный сайт FreeRide](https://psevdogroup.github.io/FreeRide-The-Forest-Zipline-Mod/ru/)** · [Все проекты PsevdoGroup](https://psevdogroup.github.io/)

**Бесплатный мод на зиплайны для оригинальной The Forest (2018) на ПК.** Позволяет строить длинные тросы на земле и деревьях без стандартного ограничения длины, подниматься по тросу вверх и перевозить брёвна к верхней точке.

**[Скачать FreeRide 1.0.1.1 для The Forest](https://github.com/PsevdoGroup/FreeRide-The-Forest-Zipline-Mod/releases/download/v1.0.1.1-preview1/FreeRide_1.0.1.1_Coop_ThreePlayer_AllInOne_x64.zip)** · [Описание обновления](https://github.com/PsevdoGroup/FreeRide-The-Forest-Zipline-Mod/releases/tag/v1.0.1.1-preview1)

Текущая сборка — **1.0.1.1 Preview 1**. В предыдущей сборке в сессии втроём подтверждены подъём клиента по тросу (до 783,8 м) и прибытие бревна наверх (397,6 м). Текущая сборка содержит экспериментальное исправление строительства длинных тросов со второго конца; оно и полная стабильность кооператива ещё требуют проверки. Для кооператива используйте отдельный приватный мир.

### Возможности

- Снятие стандартного ограничения длины зиплайнов (470 игровых единиц).
- Smart Rope Cost: одна верёвка за каждые начатые семь верёвок оригинальной стоимости, максимум 12 для новых наземных тросов и тросов между деревьями. Вместимость инвентаря и остальные рецепты не изменены.
- Экспериментальное исправление строительства длинных тросов со второго конца: изменён сетевой приоритет незавершённого зиплайна без увеличения общей дальности синхронизации. Проверка в кооперативе ещё предстоит.
- Движение по тросам в обе стороны: обычный спуск и подъём.
- Отправка одного бревна вверх по тросу.
- Настройка клавиши подъёма, в том числе на клавиатурах без NumPad.
- Оптимизация предварительного отображения длинных тросов.
- Экспериментальный кооператив: хост и два друга.
- Автоматическая установка BepInEx и FreeRide на совместимую игру.

### Как установить мод на тросы

1. Закройте The Forest.
2. Скачайте All-in-One ZIP и полностью распакуйте его.
3. Запустите `Install-FreeRide.bat`.
4. При необходимости укажите путь к папке с `TheForest.exe`.
5. После сообщения `INSTALL OK` запустите игру через Steam.

Требования: оригинальная **The Forest 1.11b, Windows x64**, BepInEx 5.4.23.5. Не для Sons of the Forest. GIROY и ModAPI не нужны.

### Как подниматься по тросу и перевозить брёвна?

Подойдите к нижней части готового зиплайна и нажмите **Num5**. Если в руках есть брёвна, отправится одно бревно; если брёвен нет, начнётся подъём игрока.

### Как изменить клавишу без нампада?

После первого запуска версии 1.0.1.1 закройте игру, откройте файл `The Forest/BepInEx/config/giroy.freeride.cfg` и измените `UpwardKey = Keypad5` на `UpwardKey = F6` или `UpwardKey = Alpha5`. Сохраните файл и перезапустите игру.

### Работает ли мод в мультиплеере?

На предыдущей сборке в сессии втроём проверены подъём клиента и перевозка брёвен. Последнее исправление строительства ещё не проверено. Все участники должны установить одну и ту же обновлённую сборку FreeRide, несмотря на неизменный номер версии. Перед сменой сборки завершите или отмените незаконченные чертежи. Настройка клавиши у каждого своя. Выделенные серверы не поддерживаются.

## Support / Поддержка

Report issues through the [GitHub Issues page](https://github.com/PsevdoGroup/FreeRide-The-Forest-Zipline-Mod/issues). Include the mod version, game version, reproduction steps, and relevant `BepInEx/FreeRide.log` and `BepInEx/LogOutput.log` excerpts. Remove personal information from logs before posting.

This repository contains public downloads and documentation. Development source code is maintained separately. FreeRide is an independent community mod, not an official Endnight Games product.
