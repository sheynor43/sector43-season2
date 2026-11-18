# Sector 43 · Season 2 — установка модов для TLauncher и других лаунчеров без поддержки .mrpack
#
# Скачивает моды сборки из последнего релиза (только официальные файлы с Modrinth, с проверкой хеша)
# в папку mods. По умолчанию ставит обязательные и необязательные клиентские моды.
#
# Запуск (PowerShell):
#   irm https://raw.githubusercontent.com/sheynor43/sector43-season2/main/tools/install-mods.ps1 | iex
# С параметрами (сохрани файл и запусти):
#   powershell -ExecutionPolicy Bypass -File install-mods.ps1 -ModsDir "D:\Games\.minecraft\mods" -NoOptional

param(
    [string]$ModsDir = (Join-Path $env:APPDATA ".minecraft\mods"),
    [switch]$NoOptional
)

$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$headers = @{ "User-Agent" = "sector43-season2-installer" }

Write-Host "Sector 43 · Season 2 — установка модов" -ForegroundColor Cyan
Write-Host "Папка модов: $ModsDir"

$release = Invoke-RestMethod -Uri "https://api.github.com/repos/sheynor43/sector43-season2/releases/latest" -Headers $headers
$asset = $release.assets | Where-Object { $_.name -like "*.mrpack" } | Select-Object -First 1
if (-not $asset) { throw "В последнем релизе нет файла .mrpack" }
Write-Host "Сборка: $($asset.name) (релиз $($release.tag_name))"

$packFile = Join-Path $env:TEMP "sector43-pack.zip"
Invoke-WebRequest -Uri $asset.browser_download_url -OutFile $packFile -UseBasicParsing -Headers $headers

Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip = [IO.Compression.ZipFile]::OpenRead($packFile)
try {
    $reader = New-Object IO.StreamReader($zip.GetEntry("modrinth.index.json").Open(), [Text.Encoding]::UTF8)
    $index = $reader.ReadToEnd() | ConvertFrom-Json
    $reader.Close()
} finally {
    $zip.Dispose()
}
Remove-Item $packFile -ErrorAction SilentlyContinue

Write-Host "Нужно: Minecraft $($index.dependencies.minecraft) + NeoForge $($index.dependencies.neoforge)" -ForegroundColor Yellow
New-Item -ItemType Directory -Force -Path $ModsDir | Out-Null

$wanted = @()
$downloaded = 0
foreach ($file in $index.files) {
    $side = $file.env.client
    if ($side -eq "unsupported") { continue }
    if ($NoOptional -and $side -eq "optional") { continue }

    $name = Split-Path $file.path -Leaf
    $wanted += $name
    $target = Join-Path $ModsDir $name
    if ((Test-Path $target) -and ((Get-FileHash $target -Algorithm SHA1).Hash.ToLower() -eq $file.hashes.sha1)) {
        continue
    }
    Write-Host "  скачиваю $name"
    Invoke-WebRequest -Uri $file.downloads[0] -OutFile $target -UseBasicParsing -Headers $headers
    if ((Get-FileHash $target -Algorithm SHA1).Hash.ToLower() -ne $file.hashes.sha1) {
        Remove-Item $target
        throw "Файл $name скачался с ошибкой (хеш не совпал). Запусти скрипт ещё раз."
    }
    $downloaded++
}

$extra = Get-ChildItem -Path $ModsDir -Filter *.jar | Where-Object { $wanted -notcontains $_.Name }
Write-Host ""
Write-Host "Готово: модов в сборке $($wanted.Count), скачано новых $downloaded." -ForegroundColor Green
if ($extra) {
    Write-Host "В папке есть моды не из сборки — удали их, иначе античит не пустит на сервер:" -ForegroundColor Red
    $extra | ForEach-Object { Write-Host "  $($_.Name)" }
    Write-Host "(моды из списка разрешённых в вики оставь)"
}
