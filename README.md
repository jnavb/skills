# skills

My [Claude Code](https://claude.com/claude-code) skills. Every skill is prefixed `j-` so mine stand out from installed ones.

## Install

```sh
git clone https://github.com/jnavb/skills.git
cd skills
./install.sh
```

`install.sh` links each skill into `~/.claude/skills/`, its `bin/` tools into `~/.local/bin/` (make sure that's on your `PATH`), and runs its `setup.sh` to install dependencies. Safe to rerun; `git pull` updates the skills in place.

## Skills

| Skill | What it does |
|---|---|
| [`j-draw`](j-draw/SKILL.md) | Draws diagrams and charts in a pane next to the conversation in the [Rex](https://www.superlogical.com/rex) terminal. The agent writes [D2](https://d2lang.com) (sketch mode, dark theme, ELK layout) or a Vega-Lite spec and pipes it to `rex-draw`, which renders it, picks the pane side and layout that show it largest, and displays it with kitty graphics. Scroll to zoom, drag to pan, double-click to fit. |

### j-draw requirements

- macOS with [Homebrew](https://brew.sh) and Python 3
- The Rex terminal (`rex` on `PATH`); outside Rex, `rex-draw` says so and the agent falls back to text
- `setup.sh` installs `d2`, `librsvg` and a venv in `~/.local/share/rex-draw/` with `vl-convert-python` (charts) and Pillow (zoom)

## License

[MIT](LICENSE)
