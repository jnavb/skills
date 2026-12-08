---
name: j-draw
description: Draw a diagram or chart in a Rex pane next to the conversation (D2 sketch, dark, kitty graphics). Use when the user asks to draw, diagram, sketch or visualize something (architecture, flow, sequence, states, a design board, a chart of numbers), or when a long explanation would be clearer as a picture.
---

# Draw in a Rex pane

Write diagram **source** and pipe it to `rex-draw`. It renders (dark theme, sketch mode, ELK) in both directions, picks the pane side (below or right of the agent's pane) and layout that show it largest, and reuses that one pane. It only moves the pane to the other side when that is clearly better; `--side right|below` forces a side. You only pay tokens for the source.

```bash
cat <<'EOF' | rex-draw -          # D2 (default)
...d2 source...
EOF
rex-draw --type vl - <<'EOF'      # Vega-Lite chart (dark config added)
{...spec...}
EOF
rex-draw --plain file.d2          # D2 without sketch mode (only if sketch hurts)
rex-draw --close                  # close the pane when the user is done
```

It prints one line: `shown in … pane …`; `render error:` with the D2 error (fix the source and rerun, don't explain it to the user); or `… NOT visible` when the user's pane is zoomed/fullscreen in Rex or they're on another tab — tell them in one line.

## Rules

- **D2 sketch mode is the default style.** Don't set `theme-id`, `sketch` or `layout-engine` in the source; `rex-draw` sets them. Plain D2 only if the user asks or sketch makes it unreadable.
- **Don't look at the render** (reading the PNG costs ~1.5k tokens). Only check a low-res copy if the user reports a problem or it's a new kind of diagram you haven't drawn before.
- **Keep it readable:** ~12 boxes max. Bigger → an overview plus separate detail diagrams, drawn one after another.
- Say in one line what you drew; don't describe the picture back.
- The pane zooms with the mouse: wheel/trackpad scroll zooms at the cursor, drag pans, double-click fits (keys `+`/`-`/`hjkl`/`0` only if the pane has keyboard focus). Mention it only if a diagram is dense or they ask.
- Outside Rex, `rex-draw` says so: draw it as Unicode text in the chat instead.
- It can be real code or a design board / idea — your call. If it describes existing code, base it on what you've read; say if parts are guesses.

## Pick the diagram type first

| Question | Draw | D2 hint |
|---|---|---|
| How is it built? | architecture with containers | `app: App { a; b }`, `a -> b: label` |
| What happens when…? | sequence diagram | `x: { shape: sequence_diagram; a -> b: msg }` |
| What states can it be in? | state diagram | boxes + labelled arrows, `[*]` as `start: {shape: circle}` |
| Design board / options | grid of cards | `grid-columns: 3`, one container per option |
| How do numbers compare? | chart | Vega-Lite (`--type vl`), never boxes |
| Tiny (≤ 5 boxes) | Unicode text in the chat | no `rex-draw` needed |

Useful D2: `shape: person|cylinder|hexagon|page|circle`, `style.stroke-dash: 3`, `style.animated: true`, highlight the main path with `{style.stroke: "#ffcf5c"; style.stroke-width: 3}`, `near: top-center` + `shape: text` for a title.
