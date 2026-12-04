param(
    [string]$Repo = "arikatuo/tappet",
    [string]$InstallDir = (Join-Path ([Environment]::GetFolderPath("Desktop")) "拍拍桌宠")
)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'

$assetUrl = "https://github.com/$Repo/releases/latest/download/TapPet-win64.zip"
$mirrors = @(
    $assetUrl,
    "https://gh-proxy.com/$assetUrl"
)

$zipPath = Join-Path ([IO.Path]::GetTempPath()) ("tappet-" + [Guid]::NewGuid().ToString("N") + ".zip")

Write-Host "正在下载 拍拍桌宠 (TapPet) 最新版..." -ForegroundColor Cyan
$downloaded = $false
foreach ($url in $mirrors) {
    try {
        Invoke-WebRequest -Uri $url -OutFile $zipPath -UseBasicParsing -TimeoutSec 45
        if ((Test-Path $zipPath) -and (Get-Item $zipPath).Length -gt 100000) {
            $downloaded = $true
            break
        }
    } catch {
        Write-Host "尝试下一线路..." -ForegroundColor Yellow
    }
}
if (-not $downloaded) {
    throw "下载失败，请检查网络连接或手动访问 https://github.com/$Repo/releases 下载。"
}

# Stop existing instance if running
Get-Process "拍拍桌宠" -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Milliseconds 300

New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null
Expand-Archive -Path $zipPath -DestinationPath $InstallDir -Force
Remove-Item $zipPath -Force -ErrorAction SilentlyContinue

$exePath = Join-Path $InstallDir "拍拍桌宠.exe"
if (-not (Test-Path $exePath)) {
    throw "解压完成但未找到 拍拍桌宠.exe"
}

Write-Host "安装完成！已放到：$InstallDir（整个文件夹绿色便携，可随意移动到任意位置）" -ForegroundColor Green
Write-Host "正在启动 拍拍桌宠..." -ForegroundColor Green
Start-Process -FilePath $exePath -WorkingDirectory $InstallDir
