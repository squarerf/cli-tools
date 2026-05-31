# CLI Tools - 个人命令行工具清单

本机已安装的 CLI 工具汇总，便于重装系统时快速恢复环境。

**扫描时间**：2026-05-31
**系统**：Windows 11 Home China 10.0.22631

---

## 📦 包管理器

### winget — Windows 官方包管理器

- **版本**：v1.9.25200
- **功能**：Windows 应用程序包管理器，类似 Linux 的 apt/yum
- **场景**：安装、更新、卸载 Windows 应用

```powershell
# 搜索包
winget search <package>

# 安装包
winget install <package>

# 更新所有包
winget upgrade --all

# 列出已安装
winget list
```

### npm — Node.js 包管理器

- **版本**：11.13.0
- **功能**：Node.js 生态的包管理器
- **场景**：安装 JavaScript 工具和库

```bash
# 全局安装
npm install -g <package>

# 项目初始化
npm init

# 安装依赖
npm install

# 运行脚本
npm run <script>
```

### pip — Python 包管理器

- **功能**：Python 生态的包管理器
- **场景**：安装 Python 库和工具

```bash
# 安装包
pip install <package>

# 安装指定版本
pip install <package>==1.0.0

# 导出依赖
pip freeze > requirements.txt

# 从文件安装
pip install -r requirements.txt
```

---

## 🔧 Git 相关

### git — 版本控制

- **版本**：2.54.0
- **功能**：分布式版本控制系统
- **场景**：代码版本管理、协作开发

```bash
# 初始化仓库
git init

# 克隆仓库
git clone <url>

# 提交更改
git add .
git commit -m "message"

# 分支操作
git branch <name>
git checkout <branch>
git merge <branch>

# 查看状态
git status
git log --oneline
```

### gh — GitHub 官方 CLI

- **版本**：2.93.0
- **功能**：GitHub 命令行工具
- **场景**：PR 管理、Issue 管理、仓库操作

```bash
# 登录
gh auth login

# 克隆仓库
gh repo clone owner/repo

# 创建仓库
gh repo create my-repo --public

# PR 操作
gh pr list
gh pr create
gh pr checkout 123
gh pr merge 123

# Issue 操作
gh issue list
gh issue create --title "Bug" --body "Description"
```

### lazygit — Git 终端 UI

- **版本**：0.62.1
- **功能**：简单的终端 Git 界面
- **场景**：可视化 Git 操作，快速提交

```bash
# 启动
lazygit

# 键盘快捷键
# 空格 - 暂存/取消暂存
# c - 提交
# p - 拉取
# P - 推送
# b - 切换分支
# z - 撤销
# . - 显示更多命令
```

---

## 🔍 搜索工具

### fzf — 模糊查找器

- **版本**：0.73.1
- **功能**：通用的命令行模糊查找器
- **场景**：搜索文件、命令历史、进程、Git 分支

```bash
# 搜索文件
fzf

# 搜索并用 vim 打开
vim $(fzf)

# 搜索历史命令
history | fzf

# 搜索并 kill 进程
kill $(ps aux | fzf | awk '{print $2}')

# 搜索文件并预览
fzf --preview 'cat {}'
```

### ripgrep (rg) — 快速搜索

- **版本**：15.1.0
- **功能**：比 grep 快 10 倍的递归搜索工具
- **场景**：代码搜索、文本查找

```bash
# 搜索文本
rg "pattern"

# 搜索特定文件类型
rg "pattern" --type py

# 忽略大小写
rg -i "pattern"

# 显示行号
rg -n "pattern"

# 只显示文件名
rg -l "pattern"

# 搜索并替换预览
rg "old" --replace "new"
```

---

## 📄 文件工具

### bat — 带语法高亮的 cat

- **版本**：0.26.1
- **功能**：cat 命令的现代替代品
- **场景**：查看代码文件、带语法高亮

```bash
# 查看文件
bat README.md

# 查看多个文件
bat file1.py file2.py

# 显示不可见字符
bat -A file.txt

# 无分页输出
bat --plain file.txt

# 设置为默认 cat
alias cat='bat'
```

### jq — JSON 处理器

- **版本**：1.8.1
- **功能**：轻量级命令行 JSON 处理器
- **场景**：JSON 查询、转换、格式化

```bash
# 格式化 JSON
echo '{"name":"test"}' | jq '.'

# 提取字段
cat data.json | jq '.name'

# 数组操作
cat data.json | jq '.items[0]'

# 过滤
cat data.json | jq '.[] | select(.age > 25)'

# 紧凑输出
cat data.json | jq -c '.'
```

---

## 🌐 网络工具

### curl — 数据传输

- **版本**：8.19.0
- **功能**：命令行数据传输工具
- **场景**：HTTP 请求、文件下载、API 测试

```bash
# GET 请求
curl https://api.example.com

# POST 请求
curl -X POST -d '{"name":"test"}' -H "Content-Type: application/json" https://api.example.com

# 下载文件
curl -O https://example.com/file.zip

# 保存到文件
curl -o output.html https://example.com

# 显示响应头
curl -I https://example.com
```

### httpie — 用户友好的 HTTP 客户端

- **版本**：3.2.4
- **功能**：直观的 HTTP 客户端，替代 curl
- **场景**：API 测试、HTTP 调试

```bash
# GET 请求
http GET https://api.github.com/users/octocat

# POST 请求
http POST https://api.example.com/users name=john age:=25

# 带 Headers
http GET https://api.example.com Authorization:"Bearer token"

# 下载文件
http --download https://example.com/file.zip

# 会话管理
http --session=login POST https://api.example.com/login user=admin pass=123
```

### yt-dlp — 视频下载

- **版本**：2026.03.17
- **功能**：功能强大的视频下载工具，支持 1000+ 网站
- **场景**：下载 YouTube、Bilibili 等视频

```bash
# 下载视频
yt-dlp https://www.youtube.com/watch?v=xxxxx

# 下载音频
yt-dlp -x --audio-format mp3 URL

# 选择质量
yt-dlp -f "bestvideo[height<=720]+bestaudio" URL

# 下载字幕
yt-dlp --write-sub --sub-lang zh-CN URL

# 列出可用格式
yt-dlp --list-formats URL
```

---

## 🎨 终端增强

### zoxide — 智能目录跳转

- **版本**：0.9.9
- **功能**：学习你的 cd 习惯，快速跳转到常用目录
- **场景**：快速切换目录

```bash
# 跳转到目录（学习模式）
z project

# 跳转到包含关键词的目录
z doc

# 交互式选择
zi

# 查看所有记录
zoxide query --list
```

**配置**：
```powershell
# PowerShell
Invoke-Expression (& { (zoxide init powershell | Out-String) })

# Bash
eval "$(zoxide init bash)"
```

### starship — 跨 shell 提示符

- **版本**：1.25.1
- **功能**：轻量级、可定制的跨 shell 提示符
- **场景**：美化终端、显示 Git 状态、语言版本

**显示信息**：
- 当前目录
- Git 分支和状态
- 编程语言版本
- 命令执行时间
- 错误状态

**配置**：
```powershell
# PowerShell
Invoke-Expression (&starship init powershell)

# Bash
eval "$(starship init bash)"
```

### tldr — 简化帮助文档

- **版本**：3.5.0
- **功能**：简化版的 man pages，提供实用命令示例
- **场景**：快速查找命令用法

```bash
# 查看命令帮助
tldr tar

# 更新缓存
tldr --update

# 搜索命令
tldr --search "compress"

# 查看特定平台
tldr -p linux tar
tldr -p windows dir
```

---

## 💻 编程语言

### Node.js — JavaScript 运行时

- **版本**：v24.16.0
- **功能**：JavaScript 运行时环境
- **场景**：服务器端 JavaScript、工具开发

```bash
# 运行脚本
node script.js

# 交互式 REPL
node

# 版本管理
nvm use 18
```

### Java — JVM 语言

- **版本**：19.0.2
- **功能**：跨平台编程语言
- **场景**：企业应用、Android 开发

```bash
# 编译
javac Main.java

# 运行
java Main

# 版本
java --version
```

---

## 🤖 AI 相关

### opencli — AI 驱动的网站 CLI 化工具

- **版本**：1.8.1
- **功能**：将任何网站变成命令行工具，AI 驱动
- **场景**：自动化网页操作、数据提取

```bash
# 列出可用命令
opencli list

# 验证 CLI 定义
opencli validate

# 浏览器操作
opencli browser open https://example.com
opencli browser click "button"
opencli browser fill "input" "value"
opencli browser extract

# 分析网页
opencli analyze https://example.com
```

**特点**：
- 零配置，开箱即用
- AI 自动识别网页元素
- 支持 Chrome 浏览器控制
- 可导出为独立 CLI 工具

### ollama — 本地 LLM 运行

- **版本**：0.24.0
- **功能**：在本地运行大型语言模型
- **场景**：本地 AI 推理、隐私保护

```bash
# 下载模型
ollama pull llama3

# 运行模型
ollama run llama3

# 列出模型
ollama list

# 删除模型
ollama rm llama3

# 显示模型信息
ollama show llama3
```

### Claude Code — AI 编程助手

- **版本**：2.1.158
- **功能**：Anthropic 官方 AI 编程工具
- **场景**：代码生成、调试、重构

```bash
# 启动交互模式
claude

# 执行单次命令
claude "explain this code"

# 代码审查
claude review

# 生成代码
claude "create a REST API with Express"
```

### VS Code — 代码编辑器

- **版本**：1.122.1
- **功能**：微软开发的代码编辑器
- **场景**：代码编辑、调试、Git 集成

```bash
# 打开文件
code file.js

# 打开目录
code .

# 安装扩展
code --install-extension <extension>

# 比较文件
code --diff file1.js file2.js
```

---

## 🚀 快速安装脚本

### Windows (PowerShell)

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
winget install Microsoft.WindowsTerminal --source winget

# Node.js 工具
npm install -g tldr opencli

# Python 工具
pip install httpie yt-dlp
```

### Linux/Mac

```bash
# Homebrew (Mac)
brew install fzf ripgrep bat lazygit gh zoxide starship jq

# apt (Ubuntu)
sudo apt install fzf ripgrep bat

# 安装 Node.js 工具
npm install -g tldr opencli

# 安装 Python 工具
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
- **包管理器**：3 个 (winget, npm, pip)
- **Git 相关**：3 个 (git, gh, lazygit)
- **搜索工具**：2 个 (fzf, ripgrep)
- **文件工具**：2 个 (bat, jq)
- **网络工具**：3 个 (curl, httpie, yt-dlp)
- **终端增强**：3 个 (zoxide, starship, tldr)
- **编程语言**：2 个 (Node.js, Java)
- **AI 相关**：4 个 (opencli, ollama, Claude Code, VS Code)

---

## 🔗 相关资源

- [awesome-modern-cli](https://github.com/anthropics/awesome-modern-cli) — 现代 CLI 工具列表
- [tldr](https://tldr.sh/) — 简化帮助文档
- [starship](https://starship.rs/) — 跨 shell 提示符
- [zoxide](https://github.com/ajeetdsouza/zoxide) — 智能目录跳转
- [opencli](https://github.com/nicholasgriffintn/opencli) — AI 驱动的网站 CLI 化工具
- [ollama](https://ollama.ai/) — 本地 LLM 运行
