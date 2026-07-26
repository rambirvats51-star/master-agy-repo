# PowerShell script to run Gitleaks security scan on dev environment
Write-Host "Scanning dev environment (env/dev) for hardcoded passwords..." -ForegroundColor Cyan

$configPath = Join-Path $PSScriptRoot "..\..\.gitleaks.toml"
$devPath = $PSScriptRoot

gitleaks dir "$devPath" --config "$configPath" --verbose
