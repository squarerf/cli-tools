# CLI Tools 安装脚本 (Windows PowerShell)
# 运行方式：以管理员身份运行 PowerShell，然后执行 .\install.ps1

Write-Host "=== CLI Tools 安装脚本 ===" -ForegroundColor Cyan
Write-Host ""

# 检查 winget
if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Host "错误：未找到 winget，请先安装 App Installer" -ForegroundColor Red
    exit 1
}

# 安装函数
function Install-Tool {
    param($Name, $Package, $Source = "winget")

    Write-Host "安装 $Name..." -ForegroundColor Yellow
    if ($Source -eq "winget") {
        winget install $Package --source winget --accept-package-agreements --accept-source-agreements
    } elseif ($Source -eq "npm") {
        npm install -g $Package
    } elseif ($Source -eq "pip") {
        pip install $Package
    }

    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ $Name 安装成功" -ForegroundColor Green
    } else {
        Write-Host "✗ $Name 安装失败" -ForegroundColor Red
    }
    Write-Host ""
}

# 创建符号链接函数
function New-ToolLink {
    param($Name, $SourcePath)

    $LinkPath = "$env:LOCALAPPDATA\Microsoft\WinGet\Links\$Name"
    if (Test-Path $SourcePath) {
        New-Item -ItemType SymbolicLink -Path $LinkPath -Target $SourcePath -Force | Out-Null
        Write-Host "✓ 创建符号链接: $Name" -ForegroundColor Green
    }
}

Write-Host "=== 安装包管理器工具 ===" -ForegroundColor Cyan
Install-Tool "fzf" "junegunn.fzf"
Install-Tool "ripgrep" "BurntSushi.ripgrep.MSVC"
Install-Tool "bat" "sharkdp.bat"
Install-Tool "lazygit" "JesseDuffield.lazygit"
Install-Tool "GitHub CLI" "GitHub.cli"
Install-Tool "zoxide" "ajeetdsouza.zoxide"
Install-Tool "starship" "Starship.Starship"
Install-Tool "jq" "jqlang.jq"
Install-Tool "Windows Terminal" "Microsoft.WindowsTerminal"

Write-Host "=== 安装 Node.js 工具 ===" -ForegroundColor Cyan
Install-Tool "tldr" "tldr" "npm"
Install-Tool "opencli" "opencli" "npm"

Write-Host "=== 安装 Python 工具 ===" -ForegroundColor Cyan
Install-Tool "httpie" "httpie" "pip"
Install-Tool "yt-dlp" "yt-dlp" "pip"

Write-Host "=== 配置 Shell ===" -ForegroundColor Cyan

# PowerShell 配置
$ProfileDir = "$env:USERPROFILE\Documents\WindowsPowerShell"
$ProfilePath = "$ProfileDir\Microsoft.PowerShell_profile.ps1"

if (-not (Test-Path $ProfileDir)) {
    New-Item -ItemType Directory -Path $ProfileDir -Force | Out-Null
}

$ProfileContent = @"
# CLI 工具配置

# PATH
`$env:PATH += ";$env:LOCALAPPDATA\Microsoft\WinGet\Links"

# 别名
Set-Alias cat bat
function grep { rg @args }
function lg { lazygit }

# 初始化
Invoke-Expression (& { (zoxide init powershell | Out-String) })
Invoke-Expression (&starship init powershell)

# 函数
function mkcd { param(`$dir) mkdir `$dir -Force; Set-Location `$dir }
function cli-tools {
    Write-Host "=== 已安装的 CLI 工具 ===" -ForegroundColor Cyan
    @("fzf","rg","bat","lazygit","zoxide","starship","jq","gh","yt-dlp","http","opencli") | ForEach-Object {
        if (Get-Command `$_ -ErrorAction SilentlyContinue) {
            Write-Host "✓ `$_" -ForegroundColor Green
        } else {
            Write-Host "✗ `$_" -ForegroundColor Red
        }
    }
}
"@

Set-Content -Path $ProfilePath -Value $ProfileContent -Encoding UTF8
Write-Host "✓ PowerShell 配置已更新: $ProfilePath" -ForegroundColor Green

# Git Bash 配置
$BashrcPath = "$env:USERPROFILE\.bashrc"
$BashrcContent = @"
# CLI 工具配置

# PATH
export PATH="`$PATH:/c/Users/Lenovo/AppData/Local/Microsoft/WinGet/Links"
export PATH="`$PATH:/d/npm-global"

# 别名
alias cat='bat'
alias grep='rg'
alias lg='lazygit'

# 初始化
eval "`$(zoxide init bash)"
eval "`$(starship init bash)"

# 函数
mkcd() { mkdir -p "`$1" && cd "`$1"; }
cli-tools() {
    echo "=== 已安装的 CLI 工具 ==="
    for cmd in fzf rg bat lazygit zoxide starship jq gh yt-dlp http opencli; do
        if command -v "`$cmd" &> /dev/null; then
            echo "✓ `$cmd"
        else
            echo "✗ `$cmd"
        fi
    done
}
"@

Set-Content -Path $BashrcPath -Value $BashrcContent -Encoding UTF8
Write-Host "✓ Git Bash 配置已更新: $BashrcPath" -ForegroundColor Green

Write-Host ""
Write-Host "=== 安装完成 ===" -ForegroundColor Cyan
Write-Host "请重启终端以使配置生效" -ForegroundColor Yellow
Write-Host "运行 'cli-tools' 命令检查安装状态" -ForegroundColor Yellow
