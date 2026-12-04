# CLAUDE.md

## What this is
reveal.js slide deck for the IROS 2022 talk "Controlling the Cascade: Kinematic Planning for
N-Ball Toss Juggling" (Ploeger & Peters, TU Darmstadt). It contains NO implementation of the
planner: only `index.html`, reveal.js `dist/` and `plugin/`, and `media/` (SVG figures and
simulation/robot videos). Published at https://kploeger.github.io/controlling_the_cascade_iros2022_presentation/.
The method code lives in a separate author repo (not linked here):
https://github.com/kploeger/kinematic_planning_for_nball_toss_juggling (Python, MuJoCo).

## Build / run
Static site, no build step. Serve the folder with any HTTP server, e.g.
`python3 -m http.server 8000` and open http://localhost:8000. MathJax 2 is fetched from a CDN.

## Architecture
- `index.html` — all ~40 slides (`<section>`), reveal.js init, plugins (math, notes, zoom, ...).
- `dist/`, `plugin/` — vendored reveal.js.
- `media/` — figures and videos; some videos are referenced via github.com raw URLs.

## Docker (replication)
- `Dockerfile` (python:3.11-alpine) copies the slides to `/srv/slides`.
- Default command `docker/check_slides.sh` serves the deck headless and checks that index.html
  and every locally referenced asset returns HTTP 200, printing `[demo] RESULT: PASS|FAIL`.
- See the Dockerfile header for build/run/view commands.
