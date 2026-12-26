[CmdletBinding()]
param([string]$GamePath)

$ErrorActionPreference = 'Stop'

$currentIdentity = [Security.Principal.WindowsIdentity]::GetCurrent()
$currentPrincipal = New-Object Security.Principal.WindowsPrincipal($currentIdentity)
if (!$currentPrincipal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    try {
        $arguments = '-NoLogo -NoProfile -ExecutionPolicy Bypass -File "' + $PSCommandPath + '"'
        if ($GamePath) { $arguments += ' -GamePath "' + $GamePath.Replace('"', '') + '"' }
        $elevated = Start-Process -FilePath 'powershell.exe' -ArgumentList $arguments -Verb RunAs -WorkingDirectory $PSScriptRoot -Wait -PassThru
        exit $elevated.ExitCode
    } catch {
        Write-Host 'Administrator permission was not granted. No installation was performed.' -ForegroundColor Red
        exit 1
    }
}

$scriptRoot = $PSScriptRoot
$report = Join-Path $scriptRoot 'FreeRide-Install-Report.txt'
$expectedBepHash = '82F9878551030F54657792C0740D9D51A09500EEAE1FBA21106B0C441E6732C4'
$expectedBepVersion = '5.4.23.5'
$transcriptStarted = $false
$exitCode = 1
$tempStage = $null

function Get-Sha256([string]$Path) {
    (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash.ToUpperInvariant()
}

function Get-PeMachine([string]$Path) {
    $stream = [IO.File]::OpenRead($Path)
    try {
        $reader = New-Object IO.BinaryReader($stream)
        if ($reader.ReadUInt16() -ne 0x5A4D) { throw 'TheForest.exe has no valid DOS header.' }
        $stream.Position = 0x3c
        $peOffset = $reader.ReadInt32()
        $stream.Position = $peOffset
        if ($reader.ReadUInt32() -ne 0x4550) { throw 'TheForest.exe has no valid PE header.' }
        return $reader.ReadUInt16()
    } finally {
        $stream.Dispose()
    }
}

function Find-GamePath([string]$ProvidedPath) {
    # Use .NET path/file APIs during discovery. PowerShell's Join-Path/Test-Path
    # can throw when a Steam library points to a drive letter that is no longer mounted.
    if ($ProvidedPath) {
        $candidate = $ProvidedPath.Trim('"')
        $exePath = [IO.Path]::Combine($candidate, 'TheForest.exe')
        if ([IO.File]::Exists($exePath)) { return (Resolve-Path -LiteralPath $candidate).Path }
        throw "TheForest.exe was not found in: $candidate"
    }

    $steamRoots = New-Object System.Collections.Generic.List[string]
    $steamSeen = New-Object 'System.Collections.Generic.HashSet[string]' ([StringComparer]::OrdinalIgnoreCase)

    $pf86 = [Environment]::GetFolderPath('ProgramFilesX86')
    $pf = [Environment]::GetFolderPath('ProgramFiles')
    foreach ($base in @($pf86, $pf)) {
        if (![string]::IsNullOrWhiteSpace($base)) {
            try {
                $root = [IO.Path]::GetFullPath([IO.Path]::Combine($base, 'Steam')).TrimEnd('\')
                if ([IO.Directory]::Exists($root) -and $steamSeen.Add($root)) {
                    $steamRoots.Add($root)
                }
            } catch { }
        }
    }

    try {
        $reg = Get-ItemProperty -LiteralPath 'HKCU:\Software\Valve\Steam' -Name SteamPath -ErrorAction Stop
        $registered = ($reg.SteamPath -replace '/', '\')
        if (![string]::IsNullOrWhiteSpace($registered)) {
            $root = [IO.Path]::GetFullPath($registered).TrimEnd('\')
            # Ignore stale registry entries, including paths on disconnected drives.
            if ([IO.Directory]::Exists($root) -and $steamSeen.Add($root)) {
                $steamRoots.Add($root)
            } elseif (![IO.Directory]::Exists($root)) {
                Write-Host "Skipping unavailable Steam path: $root" -ForegroundColor DarkGray
            }
        }
    } catch { }

    $candidates = New-Object System.Collections.Generic.List[string]
    $candidateSeen = New-Object 'System.Collections.Generic.HashSet[string]' ([StringComparer]::OrdinalIgnoreCase)

    foreach ($steam in $steamRoots) {
        $defaultGame = [IO.Path]::GetFullPath([IO.Path]::Combine($steam, 'steamapps\common\The Forest'))
        if ($candidateSeen.Add($defaultGame)) { $candidates.Add($defaultGame) }

        $vdf = [IO.Path]::Combine($steam, 'steamapps\libraryfolders.vdf')
        if ([IO.File]::Exists($vdf)) {
            $raw = [IO.File]::ReadAllText($vdf)
            foreach ($match in [regex]::Matches($raw, '"path"\s+"([^"]+)"')) {
                $library = $match.Groups[1].Value.Replace('\\', '\')
                # A library may refer to a removed external drive (for example F:).
                # Check that the library root exists before building/testing its game path.
                if (![IO.Directory]::Exists($library)) {
                    Write-Host "Skipping unavailable Steam library: $library" -ForegroundColor DarkGray
                    continue
                }
                $game = [IO.Path]::GetFullPath([IO.Path]::Combine($library, 'steamapps\common\The Forest'))
                if ($candidateSeen.Add($game)) { $candidates.Add($game) }
            }
        }
    }

    $found = @($candidates | Where-Object {
        [IO.File]::Exists([IO.Path]::Combine($_, 'TheForest.exe'))
    })

    if ($found.Count -eq 1) { return (Resolve-Path -LiteralPath $found[0]).Path }
    if ($found.Count -gt 1) {
        Write-Host ''
        Write-Host 'Several The Forest installations were found. Choose one by number:'
        for ($i = 0; $i -lt $found.Count; $i++) {
            Write-Host ("  {0}. {1}" -f ($i + 1), $found[$i])
        }
        $choice = (Read-Host ("Type the number of the game folder to use (1-{0})" -f $found.Count)).Trim('"')
        $number = 0
        if ([int]::TryParse($choice, [ref]$number)) {
            if ($number -lt 1 -or $number -gt $found.Count) {
                throw 'The selected installation number is out of range.'
            }
            return (Resolve-Path -LiteralPath $found[$number - 1]).Path
        }
        if ([IO.File]::Exists([IO.Path]::Combine($choice, 'TheForest.exe'))) {
            return (Resolve-Path -LiteralPath $choice).Path
        }
        throw 'Enter one of the listed numbers or a valid folder containing TheForest.exe.'
    }

    $entered = (Read-Host 'The Forest was not found automatically. Enter the full game folder containing TheForest.exe').Trim('"')
    if (![IO.File]::Exists([IO.Path]::Combine($entered, 'TheForest.exe'))) {
        throw 'TheForest.exe was not found in the selected folder.'
    }
    return (Resolve-Path -LiteralPath $entered).Path
}

try {
    Start-Transcript -LiteralPath $report -Force | Out-Null
    $transcriptStarted = $true

    Write-Host 'FreeRide Co-op All-in-One Installer - developer preview' -ForegroundColor Cyan
    Write-Host 'This installer changes only BepInEx loader files when BepInEx is absent, and the FreeRide plugin file.'
    Write-Host 'It does not install GIROY or ModAPI and does not replace existing third-party plugins.'

    $running = @(Get-Process -Name 'TheForest' -ErrorAction SilentlyContinue)
    if ($running.Count -gt 0) { throw 'Close The Forest before installing FreeRide, then run this installer again.' }

    $game = Find-GamePath $GamePath
    Write-Host "Game folder: $game"
    $exe = Join-Path $game 'TheForest.exe'
    if ((Get-PeMachine $exe) -ne 0x8664) { throw 'This package supports the verified 64-bit The Forest build only.' }
    Write-Host 'Game architecture: x64'

    $payload = Join-Path $scriptRoot 'payload'
    $pluginSource = Join-Path $payload 'FreeRide.dll'
    $pluginHashFile = Join-Path $payload 'FreeRide.sha256'
    $loaderZip = Join-Path $payload 'BepInEx_win_x64_5.4.23.5.zip'
    foreach ($required in @($pluginSource, $pluginHashFile, $loaderZip)) {
        if (!(Test-Path -LiteralPath $required -PathType Leaf)) { throw "Installer package is incomplete. Missing: $required" }
    }

    $expectedPluginHash = (Get-Content -LiteralPath $pluginHashFile -Raw).Trim().ToUpperInvariant()
    if ($expectedPluginHash -notmatch '^[A-F0-9]{64}$') { throw 'The FreeRide SHA256 manifest is invalid.' }
    $actualPluginHash = Get-Sha256 $pluginSource
    if ($actualPluginHash -ne $expectedPluginHash) { throw 'FreeRide.dll SHA256 mismatch. The installer archive may be damaged.' }
    Write-Host "FreeRide SHA256 OK: $actualPluginHash"

    $winhttp = Join-Path $game 'winhttp.dll'
    $doorstop = Join-Path $game 'doorstop_config.ini'
    $bepFolder = Join-Path $game 'BepInEx'
    $coreDll = Join-Path $bepFolder 'core\BepInEx.dll'
    $hasAnyLoader = (Test-Path -LiteralPath $winhttp) -or (Test-Path -LiteralPath $doorstop) -or (Test-Path -LiteralPath $bepFolder)

    if ($hasAnyLoader) {
        if (!(Test-Path -LiteralPath $winhttp -PathType Leaf) -or
            !(Test-Path -LiteralPath $doorstop -PathType Leaf) -or
            !(Test-Path -LiteralPath $coreDll -PathType Leaf) -or
            !(Test-Path -LiteralPath (Join-Path $bepFolder 'core\0Harmony.dll') -PathType Leaf) -or
            !(Test-Path -LiteralPath (Join-Path $bepFolder 'core\BepInEx.Preloader.dll') -PathType Leaf)) {
            throw 'A partial or non-standard BepInEx/loader installation was found. Nothing was overwritten. Repair that loader manually or ask for help, then rerun the installer.'
        }

        $loaderVersion = [Reflection.AssemblyName]::GetAssemblyName($coreDll).Version.ToString()
        $harmonyPath = Join-Path $bepFolder 'core\0Harmony.dll'
        $harmonyVersion = [Reflection.AssemblyName]::GetAssemblyName($harmonyPath).Version.ToString()
        if ($loaderVersion -ne $expectedBepVersion -or $harmonyVersion -ne '2.9.0.0') {
            throw "Existing loader versions are BepInEx $loaderVersion / Harmony $harmonyVersion; this preview is verified with BepInEx $expectedBepVersion / Harmony 2.9.0.0. To protect your other mods, the installer did not replace or modify the existing loader."
        }
        Write-Host "Compatible BepInEx $loaderVersion / Harmony $harmonyVersion already exists. Preserving loader, settings, and all other plugins." -ForegroundColor Green
    } else {
        $actualBepHash = Get-Sha256 $loaderZip
        if ($actualBepHash -ne $expectedBepHash) { throw 'Bundled official BepInEx ZIP SHA256 mismatch. The installer archive may be damaged.' }
        Write-Host 'Official BepInEx archive SHA256 OK.'

        Add-Type -AssemblyName System.IO.Compression
        Add-Type -AssemblyName System.IO.Compression.FileSystem
        $tempStage = Join-Path $env:TEMP ('FreeRide-BepInEx-' + [Guid]::NewGuid().ToString('N'))
        [IO.Directory]::CreateDirectory($tempStage) | Out-Null

        $archive = [IO.Compression.ZipFile]::OpenRead($loaderZip)
        try {
            $prefix = [IO.Path]::GetFullPath($tempStage).TrimEnd('\') + '\'
            foreach ($entry in $archive.Entries) {
                $target = [IO.Path]::GetFullPath((Join-Path $tempStage $entry.FullName))
                if (!$target.StartsWith($prefix, [StringComparison]::OrdinalIgnoreCase)) { throw 'Unsafe path found inside the bundled BepInEx archive.' }
            }
        } finally {
            $archive.Dispose()
        }

        [IO.Compression.ZipFile]::ExtractToDirectory($loaderZip, $tempStage)
        foreach ($required in @(
            (Join-Path $tempStage 'winhttp.dll'),
            (Join-Path $tempStage 'doorstop_config.ini'),
            (Join-Path $tempStage 'BepInEx\core\BepInEx.dll'),
            (Join-Path $tempStage 'BepInEx\core\0Harmony.dll'),
            (Join-Path $tempStage 'BepInEx\core\BepInEx.Preloader.dll')
        )) {
            if (!(Test-Path -LiteralPath $required -PathType Leaf)) { throw "Bundled BepInEx archive is missing a required file: $required" }
        }
        $stagedVersion = [Reflection.AssemblyName]::GetAssemblyName((Join-Path $tempStage 'BepInEx\core\BepInEx.dll')).Version.ToString()
        if ($stagedVersion -ne $expectedBepVersion) { throw "Bundled BepInEx version mismatch: $stagedVersion" }

        Copy-Item -LiteralPath (Join-Path $tempStage 'BepInEx') -Destination $game -Recurse
        Copy-Item -LiteralPath (Join-Path $tempStage 'winhttp.dll') -Destination $game
        Copy-Item -LiteralPath (Join-Path $tempStage 'doorstop_config.ini') -Destination $game
        Write-Host "Installed official BepInEx $stagedVersion." -ForegroundColor Green
    }

    $pluginDir = Join-Path $game 'BepInEx\plugins\FreeRide'
    [IO.Directory]::CreateDirectory($pluginDir) | Out-Null
    $pluginDestination = Join-Path $pluginDir 'FreeRide.dll'
    if (Test-Path -LiteralPath $pluginDestination -PathType Leaf) {
        $oldHash = Get-Sha256 $pluginDestination
        if ($oldHash -eq $actualPluginHash) {
            Write-Host 'The same FreeRide build is already installed. No replacement needed.'
        } else {
            $backup = $pluginDestination + '.backup-' + (Get-Date -Format 'yyyyMMdd_HHmmss')
            Copy-Item -LiteralPath $pluginDestination -Destination $backup
            Write-Host "Previous FreeRide DLL backed up to: $backup"
            Copy-Item -LiteralPath $pluginSource -Destination $pluginDestination -Force
        }
    } else {
        Copy-Item -LiteralPath $pluginSource -Destination $pluginDestination
    }

    if ((Get-Sha256 $pluginDestination) -ne $actualPluginHash) { throw 'Installed FreeRide.dll failed its post-copy SHA256 check.' }

    Write-Host ''
    Write-Host 'INSTALL OK' -ForegroundColor Green
    Write-Host "FreeRide installed to: $pluginDestination"
    Write-Host 'GIROY and ModAPI were not installed or changed.'
    Write-Host 'BepInEx is a shared dependency and is intentionally left in place by the uninstaller.'
    Write-Host 'Launch The Forest through Steam. After the game reaches the main menu, check BepInEx\LogOutput.log.'
    $exitCode = 0
} catch {
    Write-Host ''
    Write-Host ("INSTALL FAILED: " + $_.Exception.Message) -ForegroundColor Red
    Write-Host "Report: $report"
} finally {
    if ($tempStage -and (Test-Path -LiteralPath $tempStage)) {
        Remove-Item -LiteralPath $tempStage -Recurse -Force -ErrorAction SilentlyContinue
    }
    if ($transcriptStarted) { Stop-Transcript | Out-Null }
}
exit $exitCode
