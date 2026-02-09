# Aetheris Installation Script for Windows
$ErrorActionPreference = "Stop"

Write-Host "╔═══════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   Aetheris Compiler Installation             ║" -ForegroundColor Cyan  
Write-Host "╚═══════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

$Arch = $env:PROCESSOR_ARCHITECTURE
Write-Host "✓ Architecture: $Arch" -ForegroundColor Green

if (-not (Get-Command python -ErrorAction SilentlyContinue)) {
    Write-Host "✗ Python 3.8+ required" -ForegroundColor Red
    Write-Host "  Download from: https://www.python.org/downloads/" -ForegroundColor Yellow
    exit 1
}

$PythonVersion = (python --version 2>&1).ToString()
Write-Host "✓ $PythonVersion" -ForegroundColor Green

Write-Host "→ Creating virtual environment..." -ForegroundColor Blue
if (-not (Test-Path "venv")) {
    python -m venv venv
}
.\venv\Scripts\Activate.ps1

Write-Host "→ Installing Aetheris..." -ForegroundColor Blue
python -m pip install --quiet --upgrade pip wheel setuptools
pip install --quiet -e .

$InstallDir = "$env:USERPROFILE\.local\bin"
New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null

@'
@echo off
python -m aetheris %*
'@ | Set-Content "$InstallDir\aetheris.bat"

$UserPath = [Environment]::GetEnvironmentVariable("Path", "User")
if ($UserPath -notlike "*$InstallDir*") {
    [Environment]::SetEnvironmentVariable("Path", "$UserPath;$InstallDir", "User")
    $env:Path += ";$InstallDir"
}

Write-Host ""
Write-Host "╔═══════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║   Installation Complete!                      ║" -ForegroundColor Green
Write-Host "╚═══════════════════════════════════════════════╝" -ForegroundColor Green
Write-Host ""
Write-Host "Quick Start:" -ForegroundColor Blue
Write-Host "  1. Restart PowerShell" -ForegroundColor Yellow
Write-Host "  2. Try: aetheris run examples\hello_world.aeth" -ForegroundColor Yellow
Write-Host ""
