#!/bin/bash
# setup.sh — Install note-maker into ~/.claude/
# Run: bash setup.sh

set -e

echo "=== Note Maker Installer ==="

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CLAUDE_DIR="$HOME/.claude"

# --- 1. Copy skill ---
echo "[1/2] Installing note-maker skill..."
mkdir -p "$CLAUDE_DIR/skills/note-maker"
cp "$SCRIPT_DIR/skills/note-maker/SKILL.md" "$CLAUDE_DIR/skills/note-maker/SKILL.md"

# --- 2. Verify ---
echo "[2/2] Verifying installation..."
if [ -f "$CLAUDE_DIR/skills/note-maker/SKILL.md" ]; then
    echo "  ✓ Skill installed: $CLAUDE_DIR/skills/note-maker/SKILL.md"
else
    echo "  ✗ Installation failed: SKILL.md not found"
    exit 1
fi

echo ""
echo "=== Installation complete! ==="
echo ""
echo "Usage:"
echo "  /note  — Generate structured note from current conversation"
echo ""
echo "To customize the output directory, edit:"
echo "  $CLAUDE_DIR/skills/note-maker/SKILL.md"
