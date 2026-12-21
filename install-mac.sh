#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="$SCRIPT_DIR/skills"
DEST_DIR="$HOME/.agents/skills"

MODE="${1:-copy}" # copy 或 symlink

if [ ! -d "$SRC_DIR" ]; then
  echo "找不到 skills 目录: $SRC_DIR" >&2
  exit 1
fi

mkdir -p "$DEST_DIR"

echo "正在安装 Antigravity Skills 到: $DEST_DIR (模式: $MODE)"
for skill_path in "$SRC_DIR"/*; do
  [ -d "$skill_path" ] || continue
  skill_name="$(basename "$skill_path")"
  target="$DEST_DIR/$skill_name"

  if [ -e "$target" ] || [ -L "$target" ]; then
    rm -rf "$target"
  fi

  if [ "$MODE" = "symlink" ]; then
    ln -s "$skill_path" "$target"
    echo "  [symlink] $skill_name -> $skill_path"
  else
    cp -R "$skill_path" "$target"
    echo "  [copied]  $skill_name"
  fi
done

echo ""
echo "完成！已安装 $(find "$DEST_DIR" -maxdepth 1 -mindepth 1 | wc -l | tr -d ' ') 个项目到 $DEST_DIR。"
echo "请重启 Antigravity（或新开对话）以加载新安装的 Skills。"
echo ""
echo "插件提醒（需在 Antigravity 内单独安装）："
echo "  1. Google Drive (gdrive): 在 Plugins Manager / Marketplace 中直接搜索安装并登录"
echo "  2. agy-zh-pack (中文包): https://github.com/ncdeng/agy-zh-pack"
