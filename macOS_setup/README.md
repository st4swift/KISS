# macOS 新机开发环境一键配置

一套面向 macOS（支持 Apple Silicon 与 Intel）的轻量级初始化脚本与配置文件，覆盖 Homebrew 工具链、C23 开发环境、常用多媒体/系统工具，以及开箱即用的 Zsh 与 Vim 配置。

## 文件说明

| 文件 | 说明 |
| --- | --- |
| `setup_macos.sh` | 一键安装脚本，自动安装 Homebrew、软件包，并备份部署 `~/.zshrc` 与 `~/.vimrc` |
| `.zshrc` | 独立的 Zsh 配置文件（已内置于 `setup_macos.sh` 中，可单独复用） |
| `.vimrc` | 独立的 Vim 配置文件（已内置于 `setup_macos.sh` 中，可单独复用） |

## 快速开始

将 `setup_macos.sh` 复制到新 Mac 后，在终端执行：

```bash
chmod +x setup_macos.sh
./setup_macos.sh
exec zsh
```

> **提示**：如果新 Mac 尚未安装 Xcode Command Line Tools，脚本会先弹出系统安装窗口并退出；等待安装完成后再次运行 `./setup_macos.sh` 即可继续。脚本支持重复执行，已安装的软件包会自动跳过。

## 安装软件清单

### CLI 工具与 C23 工具链（Homebrew Formulae）

- **开发与构建**：`llvm`（包含最新 `clang`、`clang++`、`clangd`、`clang-format`、`lldb`）、`cmake`、`ninja`、`git`、`vim`
- **系统与网络**：`mole`（命令行 `mo` / `mole` 清理与优化工具）、`htop`、`wget`
- **多媒体处理**：`yt-dlp`、`ffmpeg`
- **Zsh 增强插件**：`zsh-autosuggestions`、`zsh-syntax-highlighting`

### 桌面应用（Homebrew Casks）

- `zed` — 现代代码编辑器
- `iina` — macOS 原生视频播放器
- `vlc` — 跨平台全格式播放器

## 配置特性

### `.zshrc`

- **PATH 自动去重**：使用 `typeset -U path PATH`，自动兼容 Apple Silicon（`/opt/homebrew`）与 Intel（`/usr/local`），并将 `~/.local/bin` 与 Homebrew LLVM 置于系统默认工具之前。
- **彩色显示与实时高亮**：
  - 彩色提示符（用户名 / 当前目录 / 提示符区分配色）
  - `ls`（`ll` / `la` / `l`）、`grep` 与 Tab 补全菜单均启用彩色输出
  - `zsh-syntax-highlighting` 实时区分合法命令、错误命令与路径
  - `zsh-autosuggestions` 灰色历史命令自动联想，按 **`→`** 或 **`Ctrl+E`** 采纳
- **Vi 模式优化**：启用 `bindkey -v`，设置 `KEYTIMEOUT=1` 消除 `Esc` 延迟，并保留 `Ctrl+R` 历史搜索与 Insert 模式退格键。

### `.vimrc`

- **界面与配色**：混合相对行号（当前行绝对行号 + 其余行相对行号）、语法高亮、Vim 9 内置 `habamax` 暗色主题；在非默认 `Terminal.app` 终端下自动开启 `termguicolors`。
- **缩进规则**：
  - 全局默认使用空格（`expandtab`），手动按 `Tab` 步进 **2 个空格**
  - 在 `.c` / `.json` / `.jsonc` 文件中，按 `Enter` 自动换行缩进 **4 个空格**；Insert 模式下光标位于 `{|}` 或 `[|]` 中间按 `Enter` 自动展开为 4 空格缩进块
  - `Makefile` 自动切换为 `noexpandtab`，保留真实 Tab
- **C23 编程环境**：
  - 优先调用 Homebrew LLVM `clang`（自动回退至系统 `clang`），默认编译参数：`-std=c23 -Wall -Wextra -Wpedantic -g -fsanitize=address,undefined`
  - 补充 C23 新关键字高亮（`nullptr`、`constexpr`、`typeof`、`typeof_unqual`、`bool`、`true`/`false`、`_BitInt` 等），并将 `.h` 文件默认按 C 语言高亮

#### 常用 Vim 快捷键（Leader 键为 `空格`）

| 快捷键 | 功能 |
| --- | --- |
| `<F5>` 或 `空格 + r` | 保存、编译并运行当前 `.c` 文件（出错时自动打开 Quickfix 列表） |
| `<F6>` 或 `空格 + b` | 仅编译当前 `.c` 文件并在 Quickfix 中查看告警与错误 |
| `空格 + h` | 取消当前搜索高亮 |

## 单独部署配置文件

如果只需更新配置而不运行完整安装脚本：

```bash
cp ~/.zshrc ~/.zshrc.bak 2>/dev/null || true
cp ~/.vimrc ~/.vimrc.bak 2>/dev/null || true
cp .zshrc ~/.zshrc
cp .vimrc ~/.vimrc
source ~/.zshrc
```

## 备份与回滚

运行 `setup_macos.sh` 时，若 `~/.zshrc` 或 `~/.vimrc` 已存在，脚本会自动备份为带时间戳的文件：

- `~/.zshrc.bak.YYYYMMDD_HHMMSS`
- `~/.vimrc.bak.YYYYMMDD_HHMMSS`

如需恢复，将对应备份文件复制回原路径并执行 `exec zsh` 即可。
