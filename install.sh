#!/usr/bin/env bash
# Cài bộ BA Skills vào thư mục .claude/skills của một dự án Claude Code.
# Usage: ./install.sh [TARGET_DIR]   (mặc định: thư mục hiện tại)
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_SKILLS="$SCRIPT_DIR/skills"
TARGET="${1:-$(pwd)}"

if [ ! -d "$SRC_SKILLS" ]; then
  echo "Khong tim thay folder skills/ canh install.sh. Hay chay tu trong repo ba-skills." >&2
  exit 1
fi

DEST_SKILLS="$TARGET/.claude/skills"
mkdir -p "$DEST_SKILLS"

echo "Cai BA Skills vao: $DEST_SKILLS"
count=0
for dir in "$SRC_SKILLS"/*/; do
  name="$(basename "$dir")"
  rm -rf "$DEST_SKILLS/$name"
  cp -R "$dir" "$DEST_SKILLS/$name"
  echo "  + $name"
  count=$((count + 1))
done

echo "Xong. Da cai $count skill."
echo "Mo du an bang Claude Code va goi: 'viet BRD', 'review SRS', 'tu van BA'..."
