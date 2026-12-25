# 更新并部署个人主页（Franklin -> gh-pages）
# 用法（PowerShell）：
#   $env:GITHUB_TOKEN = "你的 Personal Access Token（需 repo 权限）"
#   .\deploy.ps1 -JuliaExe "C:\path\to\julia.exe"
# 说明：令牌只用于本次推送，不会写入 .git/config 或任何仓库文件。
param(
    [string]$JuliaExe = "julia",
    [string]$Username = "Dash-0730"
)

$ErrorActionPreference = "Stop"
$token = $env:GITHUB_TOKEN
if (-not $token) { throw "请先设置环境变量 GITHUB_TOKEN" }

$siteDir = $PSScriptRoot
$pushUrl = "https://x-access-token:$token@github.com/$Username/$Username.github.io.git"

# 1. 用 Julia Franklin 重新构建 __site
Push-Location $siteDir
try {
    & $JuliaExe -e 'using Franklin; optimize(minify=false)'
    if ($LASTEXITCODE -ne 0) { throw "Franklin 构建失败" }

    # 2. 推送源码到 main
    git add -A
    git commit -m "Update Franklin source" 2>$null
    git -c http.sslVerify=false push $pushUrl main

    # 3. 把 __site 内容推送到 gh-pages
    $tmp = Join-Path $env:TEMP "wxinyi-ghpages"
    if (Test-Path $tmp) { Remove-Item $tmp -Recurse -Force }
    New-Item -ItemType Directory -Path $tmp | Out-Null
    Copy-Item -Path (Join-Path $siteDir "__site\*") -Destination $tmp -Recurse -Force
    Push-Location $tmp
    try {
        git init -b gh-pages -q
        git config user.name "王心怡"
        git config user.email "$Username@users.noreply.github.com"
        git add -A
        git commit -m "Deploy Julia Franklin site" -q
        git -c http.sslVerify=false push $pushUrl gh-pages --force
    } finally {
        Pop-Location
    }
} finally {
    Pop-Location
}

Write-Output "已更新并部署到 https://$Username.github.io/"
