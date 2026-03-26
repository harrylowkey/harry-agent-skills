#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SKILLS_SRC="$SCRIPT_DIR/skills"
SCOPE="${1:---scope}"
SCOPE_VAL="${2:-global}"

if [[ "$SCOPE" == "--scope" && "$SCOPE_VAL" == "workspace" ]]; then
  TARGET="./.claude/skills"
else
  TARGET="$HOME/.claude/skills"
fi

echo "Syncing skills to: $TARGET"

for skill_dir in "$SKILLS_SRC"/*/; do
  skill_name="$(basename "$skill_dir")"
  if [[ ! -f "$skill_dir/SKILL.md" ]]; then
    echo "  SKIP $skill_name (no SKILL.md)"
    continue
  fi

  dest="$TARGET/$skill_name"
  if [[ -d "$dest" ]]; then
    echo "  SKIP $skill_name (already exists)"
    continue
  fi

  mkdir -p "$dest"
  cp "$skill_dir/SKILL.md" "$dest/SKILL.md"

  # Copy optional support files
  [[ -f "$skill_dir/template.md" ]] && cp "$skill_dir/template.md" "$dest/template.md"
  [[ -d "$skill_dir/examples" ]] && cp -r "$skill_dir/examples" "$dest/"

  echo "  ADD $skill_name"
done

echo ""
echo "Done! Synced skills to $TARGET"
echo ""
echo "Usage in Claude Code:"
echo "  /code-review  /architect  /debug  /test-writer  /db-design"
echo "  /devops  /security-review  /api-design  /performance  /refactor"
