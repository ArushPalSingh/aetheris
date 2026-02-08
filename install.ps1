# Aetheris Installation Script for Windows
$ErrorActionPreference = "Stop"

Write-Host "╔═══════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   Aetheris Compiler Installation Script      ║" -ForegroundColor Cyan
Write-Host "╚═══════════════════════════════════════════════╝" -ForegroundColor Cyan

# Check Python
if (-not (Get-Command python -ErrorAction SilentlyContinue)) {
    Write-Host "✗ Python not found" -ForegroundColor Red
    exit 1
}

# Create venv
if (-not (Test-Path "venv")) {
    python -m venv venv
}
.\venv\Scripts\Activate.ps1

# Install
Write-Host "→ Installing Aetheris..." -ForegroundColor Blue
python -m pip install --upgrade pip wheel setuptools
pip install -e .

# Create command
$InstallDir = "$env:USERPROFILE\.local\bin"
New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null

@'
@echo off
python -m aetheris %*
'@ | Set-Content "$InstallDir\aetheris.bat"

# Add to PATH
$UserPath = [Environment]::GetEnvironmentVariable("Path", "User")
if ($UserPath -notlike "*$InstallDir*") {
    [Environment]::SetEnvironmentVariable("Path", "$UserPath;$InstallDir", "User")
}

Write-Host ""
Write-Host "╔═══════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║   Installation Complete!                      ║" -ForegroundColor Green
Write-Host "╚═══════════════════════════════════════════════╝" -ForegroundColor Green
Write-Host "Usage: aetheris build <file>"
