# ==================================================
#           MULTITOOL DC - 1-LINE INSTALLER
# ==================================================
# Windows PowerShell Quick Setup & Auto-Dependency Resolver
# Run: irm https://raw.githubusercontent.com/madannxd-jpg/multitool-pc/main/install.ps1 | iex

$ErrorActionPreference = "SilentlyContinue"

# 1. Ensure TLS 1.2 and TLS 1.3 support
try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 -bor [Net.SecurityProtocolType]::Tls13
} catch {
    try {
        [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    } catch {}
}

# 2. Bypass process execution policy
try {
    Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force
} catch {}

Write-Host ""
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "          MULTITOOL DC - WINDOWS SETUP            " -ForegroundColor Cyan
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "[*] Checking system requirements and setup..." -ForegroundColor Yellow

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

Write-Host "[*] Downloading standalone MultiTool binary..." -ForegroundColor Blue
try {
    Invoke-WebRequest -Uri "$baseUrl/multitool.exe" -OutFile $exePath -UseBasicParsing -TimeoutSec 60
} catch {
    try {
        (New-Object System.Net.WebClient).DownloadFile("$baseUrl/multitool.exe", $exePath)
    } catch {
        Write-Host "[!] Download failed. Please check internet connection." -ForegroundColor Red
        return
    }
}

# Unblock file if Windows SmartScreen blocked it
if (Get-Command Unblock-File -ErrorAction SilentlyContinue) {
    Unblock-File -Path $exePath -ErrorAction SilentlyContinue
}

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

# Create desktop launcher / run.bat helper
$batPath = Join-Path $installDir "run.bat"
Set-Content -Path $batPath -Value "@echo off`r`ntitle MultiTool DC`r`ncd /d `"%~dp0`"`r`nstart multitool.exe`r`nexit"

# Configure global 'multitool' command in WindowsApps (Default in Windows 10/11 PATH)
$windowsApps = Join-Path $env:LOCALAPPDATA "Microsoft\WindowsApps"
if (Test-Path $windowsApps) {
    $cmdShim = Join-Path $windowsApps "multitool.cmd"
    Set-Content -Path $cmdShim -Value "@echo off`r`ncd /d `"$installDir`"`r`nstart multitool.exe"
}

# Add to User PATH
try {
    $userPath = [Environment]::GetEnvironmentVariable("Path", "User")
    if ($userPath -notlike "*$installDir*") {
        [Environment]::SetEnvironmentVariable("Path", "$userPath;$installDir", "User")
    }
    $env:Path += ";$installDir"
} catch {}

Write-Host ""
Write-Host "==================================================" -ForegroundColor Green
Write-Host "           INSTALLATION COMPLETED! 🎉             " -ForegroundColor Green
Write-Host "==================================================" -ForegroundColor Green
Write-Host " Location: $installDir" -ForegroundColor White
Write-Host ""
Write-Host " 👉 1. Add your tokens (Max 10 per run safe limit):" -ForegroundColor Yellow
Write-Host "    $inputDir\tokens.txt" -ForegroundColor White
Write-Host ""
Write-Host " 👉 2. Launch MultiTool anytime by typing:" -ForegroundColor Yellow
Write-Host "    multitool" -ForegroundColor White
Write-Host "    (or double-click run.bat on your Desktop)" -ForegroundColor Gray
Write-Host "==================================================" -ForegroundColor Green
Write-Host ""

Start-Process -FilePath $exePath -WorkingDirectory $installDir
