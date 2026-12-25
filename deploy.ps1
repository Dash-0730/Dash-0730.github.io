# 用法（在 PowerShell 中）：
#   $env:GITHUB_TOKEN = "你的 Personal Access Token"
#   .\deploy.ps1 -Username "你的GitHub用户名" -Email "你的邮箱@example.com"
# 说明：令牌只用于本次推送，不会写入 .git/config 或任何仓库文件。
param(
    [Parameter(Mandatory = $true)][string]$Username,
    [Parameter(Mandatory = $true)][string]$Email
)

$ErrorActionPreference = "Stop"
$token = $env:GITHUB_TOKEN
if (-not $token) { throw "请先设置环境变量 GITHUB_TOKEN" }

$repo = "$Username.github.io"
$url  = "https://github.com/$Username/$repo.git"

# 同步 config.md 中的 github_user
$configPath = Join-Path $PSScriptRoot "config.md"
$config = Get-Content $configPath -Raw -Encoding utf8
$config = [regex]::Replace($config, '@def github_user\s*=\s*"[^"]*"', "@def github_user = `"$Username`"")
Set-Content -Path $configPath -Value $config -Encoding utf8 -NoNewline

if (-not (Test-Path (Join-Path $PSScriptRoot ".git"))) {
    git init
}
git config user.name "王心怡"
git config user.email $Email
git checkout -B main 2>$null
git add -A
git commit -m "Build personal homepage with Julia Franklin" 2>$null

# 用带令牌的临时 URL 推送，然后立即还原为不含令牌的远程地址
git remote remove origin 2>$null
git remote add origin "https://x-access-token:$token@github.com/$Username/$repo.git"
try {
    git push -u origin main --force
} finally {
    git remote set-url origin $url
}

Write-Output "已推送到 $url"
Write-Output "请在 GitHub 仓库 Settings -> Pages -> Source 选择 GitHub Actions，等待约 1-2 分钟后访问 https://$Username.github.io/"
