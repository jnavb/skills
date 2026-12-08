#!/bin/sh
# Install what rex-draw needs: d2 + librsvg (diagrams) and a venv with vl-convert (charts) and Pillow (zoom). Safe to rerun.
set -e
for f in d2 librsvg; do
  brew list --formula "$f" >/dev/null 2>&1 || brew install "$f"
done
VENV="$HOME/.local/share/rex-draw/venv"
[ -x "$VENV/bin/python" ] || python3 -m venv "$VENV"
"$VENV/bin/python" -c "import vl_convert" 2>/dev/null || "$VENV/bin/pip" -q install vl-convert-python
"$VENV/bin/python" -c "import PIL" 2>/dev/null || "$VENV/bin/pip" -q install pillow  # fast zoom in the viewer
command -v d2 >/dev/null && command -v rsvg-convert >/dev/null && "$VENV/bin/python" -c "import vl_convert"
echo "j-draw: dependencies ready"
