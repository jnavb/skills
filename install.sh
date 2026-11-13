#!/bin/sh
# Link every skill into ~/.claude/skills and its bin/ tools into ~/.local/bin. Safe to rerun.
set -e
cd "$(dirname "$0")"
mkdir -p ~/.claude/skills ~/.local/bin
for s in */SKILL.md; do
  d=$(dirname "$s")
  ln -sfn "$PWD/$d" ~/.claude/skills/"$d"
  [ -d "$d/bin" ] && for t in "$d"/bin/*; do ln -sf "$PWD/$t" ~/.local/bin/"$(basename "$t")"; done
  echo "linked $d"
done
