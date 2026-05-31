# CLI Tools 管理脚本

本目录包含用于管理和安装 CLI 工具的脚本。

---

## 📁 目录结构

```
D:\cli-tools\
├── README.md          # CLI 工具详细文档
├── SCRIPTS.md         # 本文件 - 脚本说明
├── install.ps1        # Windows 安装脚本
├── check.ps1          # 工具状态检查脚本
└── .git/              # Git 仓库
```

---

## 🚀 使用方法

### 安装所有工具

以管理员身份运行 PowerShell：

```powershell
cd D:\cli-tools
.\install.ps1
```

脚本会自动：
1. 安装所有 CLI 工具（winget、npm、pip）
2. 创建 PowerShell 配置文件
3. 创建 Git Bash 配置文件
4. 配置别名和初始化

### 检查工具状态

```powershell
cd D:\cli-tools
.\check.ps1
```

输出示例：
```
=== CLI Tools 状态检查 ===

--- 包管理器 ---
✓ winget: v1.9.25200
✓ npm: 11.13.0
✓ pip: pip 23.x

--- Git 相关 ---
✓ git: git version 2.54.0
✓ gh: gh version 2.93.0
✓ lazygit: version 0.62.1

...

=== 统计 ===
已安装: 18
未安装: 3
总计: 21
```

---

## 📋 工具列表

### 包管理器
- winget - Windows 官方包管理器
- npm - Node.js 包管理器
- pip - Python 包管理器

### Git 相关
- git - 版本控制
- gh - GitHub CLI
- lazygit - Git 终端 UI

### 搜索工具
- fzf - 模糊查找器
- ripgrep (rg) - 快速搜索

### 文件工具
- bat - 带语法高亮的 cat
- jq - JSON 处理器

### 网络工具
- curl - 数据传输
- httpie - HTTP 客户端
- yt-dlp - 视频下载

### 终端增强
- zoxide - 智能目录跳转
- starship - 跨 shell 提示符
- tldr - 简化帮助文档

### 编程语言
- Node.js - JavaScript 运行时
- Java - JVM 语言

### AI 相关
- opencli - AI 驱动的网站 CLI 化
- ollama - 本地 LLM 运行
- Claude Code - AI 编程助手
- VS Code - 代码编辑器

---

## ⚙️ Shell 配置

### PowerShell

配置文件位置：`$PROFILE` (通常是 `~\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1`)

```powershell
# 别名
Set-Alias cat bat
function grep { rg @args }
function lg { lazygit }

# 初始化
Invoke-Expression (& { (zoxide init powershell | Out-String) })
Invoke-Expression (&starship init powershell)
```

### Git Bash

配置文件位置：`~/.bashrc`

```bash
# 别名
alias cat='bat'
alias grep='rg'
alias lg='lazygit'

# 初始化
eval "$(zoxide init bash)"
eval "$(starship init bash)"
```

---

## 🔧 手动安装

如果脚本安装失败，可以手动执行：

```powershell
# 包管理器工具
winget install junegunn.fzf --source winget
winget install BurntSushi.ripgrep.MSVC --source winget
winget install sharkdp.bat --source winget
winget install JesseDuffield.lazygit --source winget
winget install GitHub.cli --source winget
winget install ajeetdsouza.zoxide --source winget
winget install Starship.Starship --source winget
winget install jqlang.jq --source winget

# Node.js 工具
npm install -g tldr opencli

# Python 工具
pip install httpie yt-dlp
```

---

## 📚 相关资源

- [GitHub 仓库](https://github.com/squarerf/cli-tools)
- [README.md](README.md) - 详细工具文档
