---
name: wireframe-this
description: Generate several rough, low-fidelity black-and-white wireframe layout options for a software screen/app/page and show them side by side in an HTML viewer. Use when the user asks for wireframes, layout options, mockup sketches, or "wireframe this".
---

# wireframe-this

You write a terse `.wf` DSL file; a bundled renderer turns it into sketchy SVG in a side-by-side HTML viewer. **Never write SVG/HTML yourself and never read the renderer source** — this file is all you need.

## Workflow
1. Make **3 options** unless the user says otherwise. Options must differ *structurally* (nav model, hierarchy, density, flow) — not cosmetically. Don't ask clarifying questions unless the request is unusable.
2. Write `wireframes/<slug>.wf` in the current project (create the dir).
3. Run `node <this-skill-dir>/bin/wf build wireframes/<slug>.wf --open` (the skill dir is where this SKILL.md lives). It prints warnings (unknown command, missing args, overflow) — fix them and rebuild.
   - Optional self-check: add `--png` to write `wireframes/<slug>-png/a.png…` you can look at. Only do this if layout correctness is in doubt; it costs image tokens.
4. Reply in ≤5 lines: path to the HTML + one line per option. Don't paste the DSL into chat.
5. Iterating: edit only the affected `===` block(s) with targeted edits, then rebuild. Add a new option by appending a block.

## DSL
```
canvas 1200x800              # before first === sets default; inside a block overrides it (mobile: 390x844)
=== A: Title | one-line rationale
cmd numbers… "strings" flags…   # x y = top-left. # starts a comment. "\n" = newline in strings
@r cmd …                     # red annotation   (any cmd; use for behaviour/interaction notes)
@b cmd …                     # blue annotation  (any cmd; use for questions, content notes, measurements)
```
Wireframe content is always black. Only `@r`/`@b` lines are colored (viewer can toggle them off).

| command | args | flags |
|---|---|---|
| `rect` | x y w h ["label"] | `hatch` `round` `dash` `thick` `thin` |
| `ellipse` / `circle` | x y w h / x y d ["label"] | `hatch` `dash` |
| `line` / `arrow` | x1 y1 x2 y2 | `dash` `thick` |
| `hr` / `vr` | x y len | |
| `pen` | x1 y1 x2 y2 … (freehand smoothed stroke) | `arrow` (head at end) `dash` |
| `text` | x y "str" | `h1` `h2` `h3` `sm` `xs` `b` `c`(x=center) `r`(x=right) |
| `lorem` | x y w [nlines=3] — squiggle placeholder text | |
| `para` | x y w [nlines=3] — real lorem ipsum text | `sm` `xs` |
| `img` | x y w h ["caption"] — X-box | |
| `btn` | x y w h "label" | `primary` (hatched) |
| `input` | x y w h "placeholder" | `search` `select` |
| `check` / `radio` | x y "label" | `on` |
| `toggle` | x y "label" | `on` |
| `icon` | x y [size=20] ["label"] | |
| `avatar` | x y d | |
| `nav` | x y w [h=40] "A,B,C" — first item = active | `v` (vertical) `box` |
| `list` | x y w h [rows=5] | `noavatar` `box` |
| `card` | x y w h ["title"] | `noimg` |
| `table` | x y w h ["Col,Col"] [rows=5] [cols=4] | `nocols` |
| `win` | x y w h ["title or url"] — browser/window chrome (top bar 32px) | `url` |
| `phone` | x y w h — device frame | |
| `note` | x y "text" [-> tx ty] — text with curved arrow to target; use with `@r`/`@b` | `sm` |

Any command can take `-> x y` to draw an arrow to a point.

## Tips
- Desktop 1200x800, tablet 834x1112, mobile 390x844. Use a rough 8px grid, round numbers, and leave ~24px margins.
- Use `lorem`/`list`/`card`/`table` for bulk content (1 line each) instead of many primitives; use real `text` for labels that carry meaning.
- Keep each option to ~15–35 lines. 2–4 annotations per option is plenty; put them in empty space, arrow to the subject.

## Example
```
canvas 1200x800
=== A: Left rail | Sidebar nav, content-first
rect 0 0 220 800
text 24 24 "Acme" h2
nav 0 90 220 0 "Overview,Projects,Team" v
input 250 20 420 40 "Search…" search
btn 1050 20 120 40 "New" primary
card 250 150 290 260 "Revenue"
table 250 440 920 330 "Project,Owner,Status" 6 3
@r note 600 82 "collapses to carousel\n< 768px" -> 560 160
```
