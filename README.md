# CLI Tools - 个人命令行工具清单

本机已安装的 CLI 工具汇总，便于重装系统时快速恢复环境。

**扫描时间**：2026-05-31
**系统**：Windows 11 Home China 10.0.22631

---

## 📦 包管理器

| 工具 | 版本 | 用途 |
|------|------|------|
| winget | v1.9.25200 | Windows 官方包管理器 |
| npm | 11.13.0 | Node.js 包管理器 |
| pip | - | Python 包管理器 |

---

## 🔧 Git 相关

| 工具 | 版本 | 用途 |
|------|------|------|
| git | 2.54.0 | 版本控制 |
| gh | 2.93.0 | GitHub 官方 CLI |
| lazygit | 0.62.1 | Git 终端 UI |

---

## 🔍 搜索工具

| 工具 | 版本 | 用途 |
|------|------|------|
| fzf | 0.73.1 | 模糊查找器 |
| ripgrep | 15.1.0 | 快速递归搜索 |

---

## 📄 文件工具

| 工具 | 版本 | 用途 |
|------|------|------|
| bat | 0.26.1 | 带语法高亮的 cat |
| jq | 1.8.1 | JSON 处理器 |

---

## 🌐 网络工具

| 工具 | 版本 | 用途 |
|------|------|------|
| curl | 8.19.0 | 数据传输 |
| httpie | 3.2.4 | HTTP 客户端 |
| yt-dlp | 2026.03.17 | 视频下载 |

---

## 🎨 终端增强

| 工具 | 版本 | 用途 |
|------|------|------|
| zoxide | 0.9.9 | 智能目录跳转 |
| starship | 1.25.1 | 跨 shell 提示符 |
| tldr | 3.5.0 | 简化帮助文档 |

---

## 💻 编程语言

| 工具 | 版本 | 用途 |
|------|------|------|
| Node.js | v24.16.0 | JavaScript 运行时 |
| Java | 19.0.2 | JVM 语言 |

---

## 🤖 AI 相关

| 工具 | 版本 | 用途 |
|------|------|------|
| opencli | 1.8.1 | AI 驱动的网站 CLI 化工具 |
| ollama | 0.24.0 | 本地 LLM 运行 |
| Claude Code | 2.1.158 | AI 编程助手 |
| VS Code | 1.122.1 | 代码编辑器 |

---

## 🚀 快速安装脚本

```powershell
# Windows (PowerShell)
winget install junegunn.fzf --source winget
winget install BurntSushi.ripgrep.MSVC --source winget
winget install sharkdp.bat --source winget
winget install JesseDuffield.lazygit --source winget
winget install GitHub.cli --source winget
winget install ajeetdsouza.zoxide --source winget
winget install Starship.Starship --source winget
winget install jqlang.jq --source winget
winget install Microsoft.WindowsTerminal --source winget

# Node.js 工具
npm install -g tldr opencli

# Python 工具
pip install httpie yt-dlp
```

---

## ⚙️ Shell 配置

### PowerShell ($PROFILE)

```powershell
# 别名
Set-Alias cat bat
function grep { rg @args }
function lg { lazygit }

# 初始化
Invoke-Expression (& { (zoxide init powershell | Out-String) })
Invoke-Expression (&starship init powershell)
```

### Git Bash (~/.bashrc)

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

## 📊 统计

- **总数**：21 CLI 工具
- **包管理器**：3 个
- **开发工具**：8 个
- **终端增强**：3 个
- **网络工具**：3 个
- **AI 相关**：4 个

---

## 🔗 相关资源

- [awesome-modern-cli](https://github.com/anthropics/awesome-modern-cli) — 现代 CLI 工具列表
- [tldr](https://tldr.sh/) — 简化帮助文档
- [starship](https://starship.rs/) — 跨 shell 提示符
- [zoxide](https://github.com/ajeetdsouza/zoxide) — 智能目录跳转
