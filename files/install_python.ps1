<#
.SYNOPSIS
    Standalone Automated Python Installer for Windows.
.DESCRIPTION
    Installs Python 3.11 with PATH registration via Windows Package Manager (winget)
    or directly downloads official python.org 64-bit installer.
#>

[CmdletBinding()]
param(
    [string]$Version = "3.11.9",
    [switch]$InstallAllUsers
)

$ErrorActionPreference = "Stop"

Write-Host "========================================================" -ForegroundColor Cyan
Write-Host " Automated Python Installation Helper" -ForegroundColor Cyan
Write-Host "========================================================" -ForegroundColor Cyan

# Check if Python is already installed
$existingPython = Get-Command python -ErrorAction SilentlyContinue
if ($existingPython) {
    $ver = & python --version 2>&1
    Write-Host "[INFO] Python is already installed: $ver at $($existingPython.Source)" -ForegroundColor Green
    $choice = Read-Host "Do you want to reinstall/upgrade? (y/N)"
    if ($choice -notmatch '^[yY]') {
        Write-Host "Exiting without changes." -ForegroundColor Yellow
        exit 0
    }
}

# Method 1: Try winget
$winget = Get-Command winget -ErrorAction SilentlyContinue
if ($winget) {
    Write-Host "[INFO] Installing Python 3.11 via winget..." -ForegroundColor Yellow
    try {
        winget install Python.Python.3.11 --silent --accept-source-agreements --accept-package-agreements
        Write-Host "[SUCCESS] Python installed via winget." -ForegroundColor Green
        Write-Host "[INFO] Refreshing current process PATH environment variable..." -ForegroundColor Yellow
        $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
        exit 0
    } catch {
        Write-Host "[WARNING] winget installation encountered an error. Falling back to direct installer download..." -ForegroundColor Yellow
    }
}

# Method 2: Direct web download
$installerUrl = "https://www.python.org/ftp/python/$Version/python-$Version-amd64.exe"
$installerPath = Join-Path $env:TEMP "python-installer-$Version.exe"

Write-Host "[INFO] Downloading Python $Version from $installerUrl..." -ForegroundColor Yellow
Invoke-WebRequest -Uri $installerUrl -OutFile $installerPath -UseBasicParsing

Write-Host "[INFO] Running silent installation..." -ForegroundColor Yellow
$installArgs = "/quiet InstallAllUsers=$($InstallAllUsers ? 1 : 0) PrependPath=1 Include_test=0 Include_pip=1"
$process = Start-Process -FilePath $installerPath -ArgumentList $installArgs -Wait -PassThru

if ($process.ExitCode -eq 0) {
    Write-Host "[SUCCESS] Python $Version successfully installed with PATH configured!" -ForegroundColor Green
} else {
    Write-Host "[ERROR] Installer exited with code $($process.ExitCode)." -ForegroundColor Red
}

# Cleanup
if (Test-Path $installerPath) {
    Remove-Item $installerPath -Force
}

Write-Host "`nPlease restart your terminal/IDE for PATH changes to take full effect." -ForegroundColor Cyan
