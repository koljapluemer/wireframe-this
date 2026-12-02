# wireframe-this

A skill for **Claude Code** and **Codex CLI** that draws several rough, low-fidelity wireframe layout options and shows them side by side in one HTML page.

![example](examples/screenshot.png)

- The wireframes themselves are **always black**: sketchy lines, boxes, ellipses, freehand pen strokes, real text or lorem ipsum.
- **Red and blue** are only for annotations (notes and arrows), and you can hide them in the viewer.
- **It's cheap on tokens.** The agent writes a terse DSL (about 15–35 lines per option, a few hundred tokens), not raw SVG. A bundled renderer (zero dependencies) does all the drawing.

## Install

Requires Node ≥ 16.

```bash
git clone <this repo> ~/GITHUB/wireframe-this
cd ~/GITHUB/wireframe-this
./install.sh
```

`install.sh` symlinks the repo as the skill, so `git pull` updates it everywhere:

| CLI | Location |
|---|---|
| Claude Code | `~/.claude/skills/wireframe-this` (or `$CLAUDE_CONFIG_DIR/skills`) |
| Codex CLI | `~/.codex/skills/wireframe-this` (or `$CODEX_HOME/skills`) |
| Other agents | `~/.agents/skills/wireframe-this` (only if `~/.agents` exists) |

To install by hand, do the same thing yourself: `ln -s "$PWD" ~/.claude/skills/wireframe-this`.
To install for a single project only, link the repo into `<project>/.claude/skills/` instead.

Restart the CLI after installing so it picks up the skill.

## Use

In Claude Code:

```
/wireframe-this settings page for a team chat app, 4 options, one mobile
```

Or just ask: *"wireframe 3 layouts for an invoice detail screen"*. The skill triggers on wireframe and layout-option requests.

In Codex, mention the skill (`$wireframe-this …`) or ask for wireframes.

The agent writes `wireframes/<slug>.wf`, runs the build, and opens `wireframes/<slug>.html`. To iterate, say things like *"make B denser"* or *"add an option with a bottom tab bar"*. The agent edits only the blocks involved.

### Viewer

- Options appear as cards in a grid. Each card shows the option's title and a one-line rationale.
- **Click a card** to see it fullscreen. Use ← → to switch options and Esc to close.
- Header toggles: **annotations** on/off, **sketchy** vs. clean lines, and the column count.
- Each card can be exported as **SVG** or **PNG**.
- The HTML is self-contained, so you can send it to someone as is.

### CLI (also usable by hand)

```bash
bin/wf build wireframes/foo.wf [--open] [-o out.html] [--png]   # --png: per-option PNGs via rsvg-convert
bin/wf check wireframes/foo.wf                                  # warnings only; exit 2 if any
bin/wf watch wireframes/foo.wf --open                           # rebuild on save, the page auto-reloads
```

`watch` is handy when you hand-edit the `.wf` file yourself.

## DSL at a glance

```
canvas 1200x800
=== A: Left rail | Sidebar nav, content-first
rect 0 0 220 800
nav 0 90 220 0 "Overview,Projects,Team" v
input 250 20 420 40 "Search…" search
btn 1050 20 120 40 "New" primary
card 250 150 290 260 "Revenue"
table 250 440 920 330 "Project,Owner,Status" 6 3
lorem 250 420 300 2
pen 300 700 400 650 500 690
@r note 600 82 "collapses to carousel" -> 560 160
@b note 900 600 "empty state?"
```

The full command reference is in [`SKILL.md`](SKILL.md), which is also exactly what the agent reads. A worked example with three options is in [`examples/project-dashboard.wf`](examples/project-dashboard.wf).

## Layout

```
SKILL.md            # agent instructions + DSL reference (the only file loaded into context)
bin/wf              # build / check / watch CLI (Node, no deps)
render/wf.js        # parser + sketchy SVG renderer (browser + Node)
render/viewer.html  # side-by-side viewer template
install.sh          # symlinks into ~/.claude/skills, ~/.codex/skills
examples/
```

## Notes

- Text uses a hand-drawn font when one is installed (Comic Neue, Comic Sans MS, Chalkboard, Patrick Hand, Segoe Print). Otherwise it falls back to sans-serif. On Linux, `sudo apt install fonts-comic-neue` gives the best look.
- Sketchiness is seeded, so the same file always renders the same way.
- To extend the DSL, add a `case` in `render/wf.js`, add its minimum argument count to `ARITY`, and add a row to the table in `SKILL.md`.
