#!/usr/bin/env bash
# ==============================================================================
# install.sh  ——  安装 cc-switch-linux
# install.sh  ——  Install cc-switch-linux
#
# 做两件事 / Does two things:
#   1. 把 claude-codex 复制到 ~/claude-codex (可用参数或 CC_BIN_DIR 改位置)
#      Copy claude-codex to ~/claude-codex (override with arg or CC_BIN_DIR)
#   2. 在 ~/.bashrc 追加别名 cc='<绝对路径>' (幂等, 重复运行安全)
#      Append alias cc='<abs path>' to ~/.bashrc (idempotent)
#
# 用法 / Usage:  ./install.sh [安装目录 / install dir]
# 卸载 / Uninstall: 见 README.md
# ==============================================================================
set -euo pipefail

# 安装目录: 命令行参数 > CC_BIN_DIR 环境变量 > $HOME
# Install dir: CLI arg > CC_BIN_DIR env > $HOME
INSTALL_DIR="${1:-${CC_BIN_DIR:-$HOME}}"
# 脚本所在目录 (用于定位同目录下的 claude-codex)
# Dir of this script (to locate the sibling claude-codex)
DIR="$(cd "$(dirname "$0")" && pwd)"
SCRIPT="$DIR/claude-codex"
TARGET="$INSTALL_DIR/claude-codex"
BASHRC="$HOME/.bashrc"
MARK="alias cc='$TARGET'"

[ -f "$SCRIPT" ] || { echo "✗ 找不到 / not found: $SCRIPT"; exit 1; }

# 1. 安装主脚本 / Install the main script
cp "$SCRIPT" "$TARGET"
chmod +x "$TARGET"
echo "✓ 脚本已安装 / script installed: $TARGET"

# 2. 追加别名 (若已存在则跳过) / Append alias (skip if already present)
if grep -qF "$MARK" "$BASHRC" 2>/dev/null; then
  echo "✓ 别名 cc 已存在于 ~/.bashrc (跳过) / alias already in ~/.bashrc (skip)"
else
  printf '\n# cc-switch-linux 配置切换器 / config switcher\n%s\n' "$MARK" >> "$BASHRC"
  echo "✓ 别名 cc 已追加到 ~/.bashrc / alias appended to ~/.bashrc"
fi

echo
echo "完成 / Done. 新开终端, 或运行 / open a new terminal, or run:  source ~/.bashrc"
echo "然后任意目录敲 / then from anywhere run:  cc"
