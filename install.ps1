<#
.SYNOPSIS
    Full Zero-to-Hero Portable Installer for Lavender Tokyo Night (Windows 11)
#>
$ErrorActionPreference = "SilentlyContinue"
$root = $PSScriptRoot
$utf8 = New-Object System.Text.UTF8Encoding($false)
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$backupDir = "$HOME\.lavender-tokyo-night-backup\$timestamp"

function Backup-And-Copy($src, $dest) {
    if (-not (Test-Path $src)) { return }
    $destDir = Split-Path $dest -Parent
    New-Item -ItemType Directory -Path $destDir -Force | Out-Null
    if (Test-Path $dest) {
        $rel = $dest.Replace($HOME, "HOME").Replace(":", "")
        $bkDest = Join-Path $backupDir $rel
        New-Item -ItemType Directory -Path (Split-Path $bkDest -Parent) -Force | Out-Null
        Copy-Item $dest $bkDest -Force
    }
    Copy-Item $src $dest -Force
    Write-Host "[OK] Installed -> $dest" -ForegroundColor Magenta
}

Write-Host "=== 1. Installing Core Apps, Shell & Fonts (Winget) ===" -ForegroundColor Cyan
$wingetPackages = @(
    "Git.Git", "Microsoft.PowerShell", "JanDeDobbeleer.OhMyPosh", "Starship.Starship",
    "Fastfetch-cli.Fastfetch", "Neovim.Neovim", "BurntSushi.ripgrep.MSVC",
    "LGUG2Z.komorebi", "AutoHotkey.AutoHotkey", "AmN.yasb",
    "Flow-Launcher.Flow-Launcher", "Nilesoft.Shell",
    "Discord.Discord", "Spotify.Spotify", "DEVCOM.JetBrainsMonoNerdFont"
)
if (Get-Command winget -ErrorAction SilentlyContinue) {
    foreach ($pkg in $wingetPackages) {
        Write-Host "Checking $pkg..." -ForegroundColor DarkGray
        winget install --id $pkg --exact --silent --accept-package-agreements --accept-source-agreements | Out-Null
    }
} else {
    Write-Warning "Winget not found. Please install the required packages manually."
}
$env:Path = [System.Environment]::GetEnvironmentVariable("Path", "Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path", "User")

Write-Host "`n=== 2. Deploying Fastfetch & PowerShell 7 Purple Theme ===" -ForegroundColor Cyan
$ffDestDir = "$HOME\.config\fastfetch"
New-Item -ItemType Directory -Path $ffDestDir -Force | Out-Null
$ffImgDest = "$ffDestDir\coded_in_purple.png"
Backup-And-Copy "$root\fastfetch\coded_in_purple.png" $ffImgDest
if (Test-Path "$root\fastfetch\config.jsonc") {
    $ffCfg = [IO.File]::ReadAllText("$root\fastfetch\config.jsonc")
    $portableImgPath = $ffImgDest -replace '\\', '/'
    $ffCfg = $ffCfg.Replace("{{FASTFETCH_IMG}}", $portableImgPath)
    [IO.File]::WriteAllText("$ffDestDir\config.jsonc", $ffCfg, $utf8)
    Write-Host "[OK] Fastfetch configured -> $portableImgPath" -ForegroundColor Magenta
}

$pwshDestDir = "$HOME\Documents\PowerShell"
New-Item -ItemType Directory -Path $pwshDestDir -Force | Out-Null
Get-ChildItem "$root\powershell\*" -File -ErrorAction SilentlyContinue | ForEach-Object {
    if ($_.Name -eq "profile.ps1") {
        Backup-And-Copy $_.FullName "$pwshDestDir\Microsoft.PowerShell_profile.ps1"
    } elseif ($_.Name -like "*.omp.*" -or $_.Name -eq "starship.toml") {
        Backup-And-Copy $_.FullName "$pwshDestDir\$($_.Name)"
        Backup-And-Copy $_.FullName "$HOME\.config\$($_.Name)"
    } else {
        Backup-And-Copy $_.FullName "$pwshDestDir\$($_.Name)"
    }
}
if (Get-Command pwsh -ErrorAction SilentlyContinue) {
    pwsh -NoProfile -Command "Install-Module -Name Terminal-Icons -Repository PSGallery -Force -Scope CurrentUser -AllowClobber" 2>$null
    Write-Host "[OK] PowerShell 7 profile & purple theme ready" -ForegroundColor Magenta
}

Write-Host "`n=== 3. Installing Vencord & Activating Lavender Theme ===" -ForegroundColor Cyan
$vencordDir = "$env:APPDATA\Vencord"
if (-not (Test-Path $vencordDir)) {
    Write-Host "Installing Vencord into Discord..." -ForegroundColor DarkGray
    $vcCli = "$env:TEMP\VencordInstallerCli.exe"
    Invoke-WebRequest -Uri "https://github.com/Vencord/Installer/releases/latest/download/VencordInstallerCli.exe" -OutFile $vcCli
    if (Test-Path $vcCli) { Start-Process $vcCli -ArgumentList "-install -branch stable" -Wait -NoNewWindow }
}
New-Item -ItemType Directory -Path "$vencordDir\themes", "$vencordDir\settings" -Force | Out-Null
Backup-And-Copy "$root\discord\lavender.theme.css" "$vencordDir\themes\lavender.theme.css"
$vcSettingsPath = "$vencordDir\settings\settings.json"
$vcSettings = if (Test-Path $vcSettingsPath) { Get-Content $vcSettingsPath -Raw | ConvertFrom-Json } else { [PSCustomObject]@{} }
$enabledThemes = @()
if ($vcSettings.PSObject.Properties["enabledThemes"]) { $enabledThemes = @($vcSettings.enabledThemes) }
if ($enabledThemes -notcontains "lavender.theme.css") { $enabledThemes += "lavender.theme.css" }
$vcSettings | Add-Member -NotePropertyName "enabledThemes" -NotePropertyValue $enabledThemes -Force
[IO.File]::WriteAllText($vcSettingsPath, ($vcSettings | ConvertTo-Json -Depth 10), $utf8)
Write-Host "[OK] Vencord lavender theme auto-enabled" -ForegroundColor Magenta

Write-Host "`n=== 4. Installing Spicetify & Applying TUI Lavender Theme ===" -ForegroundColor Cyan
if (-not (Get-Command spicetify -ErrorAction SilentlyContinue)) {
    Write-Host "Installing Spicetify CLI..." -ForegroundColor DarkGray
    Invoke-WebRequest -UseBasicParsing "https://raw.githubusercontent.com/spicetify/cli/main/install.ps1" | Invoke-Expression
    $env:Path = [System.Environment]::GetEnvironmentVariable("Path", "Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path", "User")
}
if (Get-Command spicetify -ErrorAction SilentlyContinue) {
    $tuiSrc  = "$root\spicetify\TUI"
    $tuiDest = "$env:APPDATA\spicetify\Themes\TUI"
    if (Test-Path $tuiSrc) {
        Get-ChildItem $tuiSrc -File | ForEach-Object { Backup-And-Copy $_.FullName (Join-Path $tuiDest $_.Name) }
    } elseif (Test-Path "$root\spicetify\user.css") {
        Backup-And-Copy "$root\spicetify\user.css" "$tuiDest\user.css"
    }
    $schemeName = "lavender"
    if (Test-Path "$tuiDest\color.ini") {
        $match = Select-String -Path "$tuiDest\color.ini" -Pattern '^\[([^\]]+)\]' | Select-Object -First 1
        if ($match) { $schemeName = $match.Matches[0].Groups[1].Value }
    }
    if (-not (Test-Path "$env:APPDATA\spicetify\config-xpui.ini")) { spicetify backup apply | Out-Null }
    spicetify config current_theme TUI
    spicetify config color_scheme $schemeName
    spicetify config inject_css 1 replace_colors 1 overwrite_assets 1
    spicetify backup apply
    Write-Host "[OK] Spicetify TUI ($schemeName) applied" -ForegroundColor Magenta
}

Write-Host "`n=== 5. Deploying YASB, Komorebi, AHK, Flow Launcher, Nilesoft & Neovim ===" -ForegroundColor Cyan
Backup-And-Copy "$root\yasb\config.yaml" "$HOME\.config\yasb\config.yaml"
Backup-And-Copy "$root\yasb\styles.css"  "$HOME\.config\yasb\styles.css"
Backup-And-Copy "$root\komorebi\komorebi.json" "$HOME\komorebi.json"
if (Test-Path "$root\komorebi\applications.json") { Backup-And-Copy "$root\komorebi\applications.json" "$HOME\applications.json" }

$installedAhkFiles = @()
Get-ChildItem "$root\keybinds\*.ahk" -ErrorAction SilentlyContinue | ForEach-Object {
    $destAhk = "$HOME\$($_.Name)"
    Backup-And-Copy $_.FullName $destAhk
    $installedAhkFiles += $destAhk
}

$flDest = "$env:APPDATA\FlowLauncher"
Backup-And-Copy "$root\flow-launcher\Settings\Settings.json" "$flDest\Settings\Settings.json"
Get-ChildItem "$root\flow-launcher\Themes\*.xaml" -ErrorAction SilentlyContinue | ForEach-Object {
    Backup-And-Copy $_.FullName "$flDest\Themes\$($_.Name)"
}

$nssTarget = @("C:\Program Files\Nilesoft Shell", "$env:LOCALAPPDATA\Programs\Nilesoft Shell") | Where-Object { Test-Path $_ } | Select-Object -First 1
if ($nssTarget -and (Test-Path "$root\nilesoft-shell\shell.nss")) {
    $nssCmd = "Copy-Item '$root\nilesoft-shell\shell.nss' '$nssTarget\shell.nss' -Force; " +
              "if (Test-Path '$root\nilesoft-shell\imports') { Copy-Item '$root\nilesoft-shell\imports\*' '$nssTarget\imports\' -Recurse -Force }; " +
              "if (Test-Path '$nssTarget\shell.exe') { Start-Process '$nssTarget\shell.exe' -ArgumentList '-r' -Wait }"
    Start-Process powershell -Verb RunAs -Wait -ArgumentList "-NoProfile -Command `"$nssCmd`""
    Write-Host "[OK] Nilesoft Shell lavender theme applied" -ForegroundColor Magenta
}

$wtDest = "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json"
if (Test-Path (Split-Path $wtDest -Parent)) { Backup-And-Copy "$root\terminal\settings.json" $wtDest }

$nvimSrc  = "$root\nvim"
$nvimDest = "$env:LOCALAPPDATA\nvim"
if (Test-Path $nvimSrc) {
    Get-ChildItem $nvimSrc -Recurse -File | ForEach-Object {
        $relPath = $_.FullName.Substring($nvimSrc.Length)
        Backup-And-Copy $_.FullName "$nvimDest$relPath"
    }
    if (Get-Command nvim -ErrorAction SilentlyContinue) {
        Write-Host "Syncing Neovim plugins & theme..." -ForegroundColor DarkGray
        nvim --headless "+Lazy! sync" +qa 2>$null
        Write-Host "[OK] Neovim theme & plugins ready" -ForegroundColor Magenta
    }
}

Write-Host "`n=== 6. Registering Startup & Reloading Services ===" -ForegroundColor Cyan
$startupFolder = "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Startup"
$ahkStartupLines = $installedAhkFiles | ForEach-Object { "start `"`" `"$_`"" }
$startupLines = @("@echo off", "start `"`" komorebic start", "start `"`" yasbc start") + $ahkStartupLines
[IO.File]::WriteAllLines("$startupFolder\lavender-rice.bat", $startupLines, $utf8)

if (Get-Command komorebic -ErrorAction SilentlyContinue) { komorebic start; komorebic reload-configuration }
if (Get-Command yasbc -ErrorAction SilentlyContinue)     { yasbc start; yasbc reload }
foreach ($ahk in $installedAhkFiles) { Start-Process $ahk }

Write-Host "`nDone! All Lavender Tokyo Night apps and themes are now active." -ForegroundColor Green
Write-Host "Previous configs backed up to: $backupDir" -ForegroundColor DarkGray