# FreeRide — The Forest Zipline Mod

**FreeRide by PsevdoGroup** is a free mod for the original **The Forest 1.11b (Steam, Windows x64)**. It extends ground and tree ziplines, adds uphill player travel and uphill log transport, and provides a compact F8 settings panel.

**Current status — 1.0.1.1 preview:** single-player behavior is being prepared for public distribution. The owner confirmed that logs now travel up a previously failing 530.8 m tree-to-tree zipline and arrive as normally pickable logs. The new graphical Setup EXE is still being validated and is not yet published. The current build has not yet been tested with remote co-op players. Do not treat multiplayer as confirmed.

## Features

- Removes the standard zipline length restriction for ground and tree ziplines; practical game and physics limits still apply.
- **Smart Rope Cost:** no more than one rope is required to build a new zipline. Other recipes and inventory capacity are unchanged.
- Uphill and downhill player travel.
- Uphill and downhill log transportation; the long tree-to-tree uphill cargo regression has passed a single-player test.
- Compact in-game F8 panel: configure the uphill key, gameplay hints and red obstacle warnings.
- Obstacle-aware placement feedback and adaptive preview updates.
- No ModAPI dependency, automatic update checker or telemetry.

## Download status

The only currently published package is **Preview 1**, an older All-in-One ZIP with manual BAT installation. It predates some of the latest development fixes and is retained in the [release archive](https://github.com/PsevdoGroup/FreeRide-The-Forest-Zipline-Mod/releases) for history. It is not the current tested development build.

The new graphical Setup EXE is in final validation. It will be published as a separate GitHub Release asset after Windows installation checks and third-party license obligations are complete. The internal SetupPayload ZIP is never the player download.

## Installation

When the new graphical installer is published:

1. Close The Forest.
2. Run `FreeRide_Setup_<version>_x64.exe`.
3. Choose Russian or English and review the terms.
4. Confirm the detected The Forest folder or select it manually.
5. Complete installation and launch The Forest through Steam.

No archive extraction or manual DLL copying will be required. The wizard is designed to preserve an existing compatible BepInEx installation, other plugins and their configuration. The exact public EXE must pass Windows acceptance before these steps become the supported release instructions.

## Requirements and controls

- Original The Forest 1.11b (Steam), Windows x64. Not for Sons of the Forest.
- Compatible BepInEx 5.4.23.5; the new installer can supply the loader when it is absent.
- Default uphill shortcut: **NumPad 5**. Press **F8** in-game to change the key, gameplay hints and obstacle warning.
- Configuration: `The Forest/BepInEx/config/psevdogroup.freeride.cfg`. Older `giroy.freeride.cfg` settings are migrated if the new configuration does not exist.
- Close the game before installing, uninstalling or manually editing configuration.

## Co-op

Co-op support remains experimental. A limited three-player session was observed on an earlier build, but host + remote-client construction, player travel visibility and cargo replication have not yet been re-tested on the current build. These tests are planned separately. All participants must use the exact same build. Dedicated servers are unsupported.

## Support and history

- [Release archive](https://github.com/PsevdoGroup/FreeRide-The-Forest-Zipline-Mod/releases)
- [Issues and bug reports](https://github.com/PsevdoGroup/FreeRide-The-Forest-Zipline-Mod/issues)
- [English project page](https://psevdogroup.github.io/FreeRide-The-Forest-Zipline-Mod/)
- [Русская страница](https://psevdogroup.github.io/FreeRide-The-Forest-Zipline-Mod/ru/)
- [PsevdoGroup website](https://psevdogroup.github.io/)

When reporting a problem, include the FreeRide version, The Forest version, steps to reproduce and relevant excerpts from `BepInEx/FreeRide.log` and `BepInEx/LogOutput.log`. Remove personal paths and other private information before sharing logs.

FreeRide is an independent community modification and is not affiliated with or endorsed by Endnight Games.