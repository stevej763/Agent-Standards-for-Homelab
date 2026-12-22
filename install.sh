#!/bin/sh
# Wires these standards into Claude Code for every project on this Mac.
# Safe to re-run: it only adds what's missing and never overwrites files.
# Adding a rule needs no re-run: list it in STANDARDS.md. A new skill does need one.
set -eu
HERE="$(cd "$(dirname "$0")" && pwd)"
CLAUDE_MD="$HOME/.claude/CLAUDE.md"
SKILLS="$HOME/.claude/skills"
IMPORT="@$HERE/STANDARDS.md"

mkdir -p "$SKILLS"
touch "$CLAUDE_MD"
if grep -qxF "$IMPORT" "$CLAUDE_MD"; then
  echo "$CLAUDE_MD already imports $HERE/STANDARDS.md"
else
  printf '\n%s\n' "$IMPORT" >> "$CLAUDE_MD"
  echo "Added $IMPORT to $CLAUDE_MD"
fi

for s in "$HERE"/skills/*/; do
  name="$(basename "$s")"
  target="$SKILLS/$name"
  if [ -L "$target" ] && [ ! -e "$target" ]; then
    echo "Skill $name is a broken link ($(readlink "$target")), left alone: remove it and re-run"
  elif [ -e "$target" ]; then
    echo "Skill $name already exists, left alone"
  else
    ln -s "${s%/}" "$target"
    echo "Linked skill $name"
  fi
done

# Every rule file should be imported, and the always-loaded total kept small.
for f in "$HERE"/rules/*.md; do
  rel="rules/$(basename "$f")"
  grep -qxF "@$rel" "$HERE/STANDARDS.md" || echo "Warning: $rel is not listed in STANDARDS.md"
done
lines="$(cat "$HERE"/rules/*.md | wc -l | tr -d ' ')"
[ "$lines" -le 200 ] || echo "Warning: rules total $lines lines (budget is 200)"
