# CLI Tools 检查脚本
# 运行方式：.\check.ps1

Write-Host "=== CLI Tools 状态检查 ===" -ForegroundColor Cyan
Write-Host ""

$tools = @(
    @{Name="winget"; Category="包管理器"},
    @{Name="npm"; Category="包管理器"},
    @{Name="pip"; Category="包管理器"},
    @{Name="git"; Category="Git 相关"},
    @{Name="gh"; Category="Git 相关"},
    @{Name="lazygit"; Category="Git 相关"},
    @{Name="fzf"; Category="搜索工具"},
    @{Name="rg"; Category="搜索工具"},
    @{Name="bat"; Category="文件工具"},
    @{Name="jq"; Category="文件工具"},
    @{Name="curl"; Category="网络工具"},
    @{Name="http"; Category="网络工具"},
    @{Name="yt-dlp"; Category="网络工具"},
    @{Name="zoxide"; Category="终端增强"},
    @{Name="starship"; Category="终端增强"},
    @{Name="tldr"; Category="终端增强"},
    @{Name="node"; Category="编程语言"},
    @{Name="opencli"; Category="AI 相关"},
    @{Name="ollama"; Category="AI 相关"},
    @{Name="claude"; Category="AI 相关"},
    @{Name="code"; Category="AI 相关"}
)

$currentCategory = ""
$installed = 0
$missing = 0

foreach ($tool in $tools) {
    if ($tool.Category -ne $currentCategory) {
        $currentCategory = $tool.Category
        Write-Host ""
        Write-Host "--- $currentCategory ---" -ForegroundColor Yellow
    }

    if (Get-Command $tool.Name -ErrorAction SilentlyContinue) {
        $version = & $tool.Name --version 2>&1 | Select-Object -First 1
        Write-Host "✓ $($tool.Name): $version" -ForegroundColor Green
        $installed++
    } else {
        Write-Host "✗ $($tool.Name): 未安装" -ForegroundColor Red
        $missing++
    }
}

Write-Host ""
Write-Host "=== 统计 ===" -ForegroundColor Cyan
Write-Host "已安装: $installed" -ForegroundColor Green
Write-Host "未安装: $missing" -ForegroundColor Red
Write-Host "总计: $($installed + $missing)" -ForegroundColor White
