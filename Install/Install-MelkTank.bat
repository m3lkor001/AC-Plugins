<# : this first part is for cmd - the rest of the file is PowerShell
@echo off
setlocal
set "MT_SELF=%~f0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ([IO.File]::ReadAllText($env:MT_SELF))"
echo.
pause
exit /b
#>
# MelkTank installer for Windows: the only file to download. It asks which client you play (Asheron's Call with Decal,
# or ACGodot), gets MelkTank Remote (the ACGodot Launcher and phone service) from the AC-Plugins packages on GitHub
# and runs its setup - which gets a private Python, the plugins (or ACGodot), MelksQB's dungeon maps and the settings
# files, adds the plugins to Decal and makes the Start menu shortcuts. Safe to run again: it repairs, and what you
# have (settings, profiles, routes) is kept.
$ErrorActionPreference = "Stop"
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
$Base = "https://raw.githubusercontent.com/m3lkor001/AC-Plugins/main/"
function Url($path) { $Base + (($path -split "/" | ForEach-Object { [uri]::EscapeDataString($_) }) -join "/") }
function Reg32($key, $name) {
    try { (Get-ItemProperty -Path ("Registry::HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\" + $key) -Name $name -ErrorAction Stop).$name }
    catch { try { (Get-ItemProperty -Path ("Registry::HKEY_LOCAL_MACHINE\SOFTWARE\" + $key) -Name $name -ErrorAction Stop).$name } catch { $null } }
}

Write-Host ""
Write-Host "  MelkTank installer" -ForegroundColor Cyan
Write-Host "  ------------------"
Write-Host "  1  Asheron's Call with Decal (the original client)"
Write-Host "  2  ACGodot"
Write-Host ""
do { $c = Read-Host "Which do you play? (1 or 2)" } until ($c -eq "1" -or $c -eq "2")
$mode = if ($c -eq "2") { "acgodot" } else { "retail" }

if ($mode -eq "retail") {
    # what the plugins need, that this can't install: said now, so nothing is a surprise later
    $need = @()
    if (-not (Reg32 "Decal\Agent" "AgentPath")) { $need += ,@("Decal 2.9.8 or newer", "https://www.decaldev.com/") }
    if (-not (Reg32 "Decal\NetworkFilters\{c51788b5-3c43-471a-8034-79d5865fd7bd}" "Assembly")) { $need += ,@("UtilityBelt", "https://utilitybelt.gitlab.io/") }
    $rel = (Get-ItemProperty "Registry::HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\NET Framework Setup\NDP\v4\Full" -ErrorAction SilentlyContinue).Release
    if (-not $rel -or $rel -lt 528040) { $need += ,@(".NET Framework 4.8", "https://dotnet.microsoft.com/download/dotnet-framework/net48") }
    if ($need.Count) {
        Write-Host ""
        Write-Host "MelkTank needs these too, and they aren't installed yet:" -ForegroundColor Yellow
        foreach ($n in $need) { Write-Host ("  - " + $n[0] + "   " + $n[1]) }
        if ((Read-Host "Open their download pages now? (Y/n)") -ne "n") { foreach ($n in $need) { Start-Process $n[1] } }
        Write-Host "Carrying on - install them whenever you like (the launcher's Setup checklist keeps track)."
    }
}

$default = "C:\Games\MelkTankRemote_Windows"
$dest = Read-Host "`nWhere should the launcher go? [$default]"
if (-not $dest) { $dest = $default }
if (Test-Path (Join-Path $dest ".git")) { Write-Host "$dest is a development copy (git) - not touched." -ForegroundColor Red; return }
if ($dest -match "OneDrive|\\Downloads(\\|$)") {
    Write-Host "Tip: a folder outside OneDrive and Downloads works best (they can lock or move files)." -ForegroundColor Yellow
}

Write-Host "`nLooking up the latest version..."
try { $v = (Invoke-WebRequest -UseBasicParsing (Url "versions.json") -Headers @{ "Cache-Control" = "no-cache" }).Content | ConvertFrom-Json }
catch { Write-Host "Couldn't reach GitHub ($($_.Exception.Message)). Check the internet connection and run this again." -ForegroundColor Red; return }
$key = if ($mode -eq "acgodot") { "remote-win-acgodot" } else { "remote-win-retail" }
$info = $v.packages.$key
if (-not $info) { Write-Host "The package list has no $key - try again later." -ForegroundColor Red; return }
Write-Host ("Downloading " + $info.label + "...")
$zip = Join-Path $env:TEMP "melktank-remote-install.zip"
try { Invoke-WebRequest -UseBasicParsing (Url $info.path) -OutFile $zip }
catch { Write-Host "The download failed ($($_.Exception.Message)) - run this again." -ForegroundColor Red; return }

# its folder in the zip, unpacked into the place you chose (files there that aren't in the zip are kept)
Add-Type -AssemblyName System.IO.Compression.FileSystem
$top = $info.top.TrimEnd("/") + "/"
$z = [IO.Compression.ZipFile]::OpenRead($zip)
try {
    foreach ($e in $z.Entries) {
        if (-not $e.FullName.StartsWith($top) -or -not $e.Name) { continue }
        $rel = $e.FullName.Substring($top.Length)
        if ($rel -split "/" -contains "..") { continue }
        $out = Join-Path $dest ($rel -replace "/", "\")
        New-Item -ItemType Directory -Force -Path (Split-Path -Parent $out) | Out-Null
        [IO.Compression.ZipFileExtensions]::ExtractToFile($e, $out, $true)
    }
} finally { $z.Dispose(); Remove-Item -Force -ErrorAction SilentlyContinue $zip }
Write-Host "MelkTank Remote is in $dest"
Write-Host ""

# its setup does the rest
$ErrorActionPreference = "Continue"
& powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $dest "setup.ps1") -Mode $mode
