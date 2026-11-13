#!/bin/sh
# Link every skill into ~/.claude/skills and its bin/ tools into ~/.local/bin,
# then run its setup.sh (dependencies) if it has one. Safe to rerun.
set -e
cd "$(dirname "$0")"
mkdir -p ~/.claude/skills ~/.local/bin
for s in */SKILL.md; do
  d=$(dirname "$s")
  ln -sfn "$PWD/$d" ~/.claude/skills/"$d"
  if [ -d "$d/bin" ]; then
    for t in "$d"/bin/*; do ln -sf "$PWD/$t" ~/.local/bin/"$(basename "$t")"; done
  fi
  echo "linked $d"
  if [ -x "$d/setup.sh" ]; then "$d/setup.sh"; fi
done
