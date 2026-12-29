# Third-party notices and release packaging

FreeRide's installer redistributes unmodified official BepInEx v5.4.23.5 Windows x64 loader files when a compatible loader is absent. Official archive SHA-256: `82F9878551030F54657792C0740D9D51A09500EEAE1FBA21106B0C441E6732C4`. The builder verifies this digest and preserves all loader binaries.

## Components and source references

- BepInEx 5.4.23.5 — MIT, https://github.com/BepInEx/BepInEx/blob/v5.4.23.5/LICENSE
- HarmonyX 2.9.0 — MIT, https://github.com/BepInEx/HarmonyX/tree/31d794f3affce55fa87c99efac7dae23a126cf52 . Includes Harmony's MIT notice (Andreas Pardeike).
- BepInEx.Harmony compatibility assemblies (BepInEx.Harmony, HarmonyXInterop, 0Harmony20) — MIT, submodule revision d4cdcb4cdeac14a0b77012165f5f5a9f5032a9fa, https://github.com/BepInEx/BepInEx.Harmony/tree/d4cdcb4cdeac14a0b77012165f5f5a9f5032a9fa
- MonoMod RuntimeDetour / Utils 22.1.29.1 — MIT, https://github.com/MonoMod/MonoMod/tree/68cf23127bd2394004e8a812b160a0862c95a309
- Mono.Cecil 0.10.4 and accompanying Mdb/Pdb/Rocks assemblies — MIT, https://github.com/jbevain/cecil/blob/98ec890d44643ad88d573e97be0e120435eda732/LICENSE.txt
- UnityDoorstop 4.5.0 — LGPL-2.1, https://github.com/NeighTools/UnityDoorstop/tree/33dab9a6733862eb81869ff08431d9478b28784b
- Inno Setup 7.1.1 — Inno Setup License, https://github.com/jrsoftware/issrc/blob/is-7_1_1/license.txt

Evidence: BepInEx v5.4.23.5's BepInEx.csproj and BepInEx.Preloader.csproj declare HarmonyX 2.9.0, MonoMod RuntimeDetour/Utils 22.1.29.1 and Mono.Cecil 0.10.4; its git tree pins the Harmony compatibility submodule to the revision above. The tag README's older dependency labels are not authoritative. The build.cake script downloads the official UnityDoorstop v4.5.0 binary release; that tag resolves to the commit above. The locally inspected loader archive matches the pinned SHA-256. These source references establish the declared upstream dependencies, not an independent reproducible build of each binary.

## UnityDoorstop corresponding source

The separate release asset [UnityDoorstop_4.5.0_source.zip](https://github.com/PsevdoGroup/FreeRide-The-Forest-Zipline-Mod/releases/download/v1.0.1.1-preview2/UnityDoorstop_4.5.0_source.zip) is the upstream corresponding source archive for the pinned commit, including build scripts and LGPL-2.1 license. It is available on the [same release page](https://github.com/PsevdoGroup/FreeRide-The-Forest-Zipline-Mod/releases/tag/v1.0.1.1-preview2) as the binary installer. The archive's 55 file hashes were checked against that upstream revision. The binary loader is unmodified. End users need only the EXE to install FreeRide.

The retrieved upstream license notices are copied into the installer and retained in the installed Licenses folder. FreeRide's own usage terms do not restrict third-party rights.


## RU — Русский

FreeRide использует перечисленные выше сторонние компоненты. Их лицензии действуют независимо от условий FreeRide. Исходный код UnityDoorstop 4.5.0 предоставляется в [отдельном архиве](https://github.com/PsevdoGroup/FreeRide-The-Forest-Zipline-Mod/releases/download/v1.0.1.1-preview2/UnityDoorstop_4.5.0_source.zip) на [странице релиза](https://github.com/PsevdoGroup/FreeRide-The-Forest-Zipline-Mod/releases/tag/v1.0.1.1-preview2). Игрокам для установки достаточно EXE. Исходники самого FreeRide в этом архиве отсутствуют.

Full upstream notices are available in the installed Licenses directory and at the upstream links above. / Полные тексты лицензий доступны в установленной папке Licenses и по ссылкам на оригинальные проекты выше.

## License texts / Тексты лицензий

- [BepInEx-MIT.txt](licenses/BepInEx-MIT.txt)
- [BepInEx.Harmony-MIT.txt](licenses/BepInEx.Harmony-MIT.txt)
- [Harmony-MIT.txt](licenses/Harmony-MIT.txt)
- [HarmonyX-MIT.txt](licenses/HarmonyX-MIT.txt)
- [InnoSetup-License.txt](licenses/InnoSetup-License.txt)
- [Mono.Cecil-MIT.txt](licenses/Mono.Cecil-MIT.txt)
- [MonoMod-MIT.txt](licenses/MonoMod-MIT.txt)
- [UnityDoorstop-LGPL-2.1.txt](licenses/UnityDoorstop-LGPL-2.1.txt)
