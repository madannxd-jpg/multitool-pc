# ==================================================
#           MULTITOOL DC - 1-LINE INSTALLER
# ==================================================
# Windows PowerShell Quick Setup
# Run: irm https://raw.githubusercontent.com/madannxd-jpg/multitool-pc/main/install.ps1 | iex

$ErrorActionPreference = "Stop"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

Write-Host ""
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "          MULTITOOL DC - WINDOWS SETUP            " -ForegroundColor Cyan
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "[*] Setting up MultiTool on your PC..." -ForegroundColor Yellow

$desktop = [Environment]::GetFolderPath("Desktop")
if (-not $desktop -or -not (Test-Path $desktop)) {
    $desktop = $HOME
}

$installDir = Join-Path $desktop "multitool"
if (-not (Test-Path $installDir)) {
    New-Item -ItemType Directory -Path $installDir -Force | Out-Null
}

$inputDir = Join-Path $installDir "input"
if (-not (Test-Path $inputDir)) {
    New-Item -ItemType Directory -Path $inputDir -Force | Out-Null
}

$baseUrl = "https://raw.githubusercontent.com/madannxd-jpg/multitool-pc/main"
$exePath = Join-Path $installDir "multitool.exe"

Write-Host "[*] Downloading multitool.exe..." -ForegroundColor Blue
Invoke-WebRequest -Uri "$baseUrl/multitool.exe" -OutFile $exePath -UseBasicParsing

# Initialize input template files
$files = @(
    @{ Name = "tokens.txt"; Content = "" },
    @{ Name = "proxies.txt"; Content = "" },
    @{ Name = "boosttoken.txt"; Content = "" },
    @{ Name = "config.json"; Content = '{"keylol": ""}' }
)

foreach ($f in $files) {
    $targetPath = Join-Path $inputDir $f.Name
    if (-not (Test-Path $targetPath)) {
        Set-Content -Path $targetPath -Value $f.Content -Encoding UTF8
    }
}

# Create run.bat helper
$batPath = Join-Path $installDir "run.bat"
Set-Content -Path $batPath -Value "@echo off`r`nstart multitool.exe`r`nexit"

Write-Host ""
Write-Host "==================================================" -ForegroundColor Green
Write-Host "           INSTALLATION COMPLETED! 🎉             " -ForegroundColor Green
Write-Host "==================================================" -ForegroundColor Green
Write-Host " Location: $installDir" -ForegroundColor White
Write-Host ""
Write-Host " 👉 1. Add your tokens to:" -ForegroundColor Yellow
Write-Host "    $inputDir\tokens.txt" -ForegroundColor White
Write-Host ""
Write-Host " 👉 2. Starting MultiTool now..." -ForegroundColor Cyan
Write-Host "==================================================" -ForegroundColor Green
Write-Host ""

Start-Process -FilePath $exePath -WorkingDirectory $installDir
