---
venue: IROS
year: 2022
repo: kploeger__controlling_the_cascade_iros2022_presentation
url: https://github.com/kploeger/controlling_the_cascade_iros2022_presentation
commit: 9549b83
paper: "Controlling the Cascade: Kinematic Planning for N-ball Toss Juggling"
languages: HTML, JavaScript (reveal.js)
ros: none
upstream_docker: none
replication_files: CLAUDE.md, Dockerfile, docker/check_slides.sh
base_image: python:3.11-alpine
gpu_required: "no"
data: bundled (slides, figures, videos)
demo: serves the reveal.js presentation headless and checks index.html + all local assets return HTTP 200
run_command: docker build --progress=plain -t osrr/kploeger__controlling_the_cascade_iros2022_presentation:demo . && docker run --rm --name osrr_cascade_slides osrr/kploeger__controlling_the_cascade_iros2022_presentation:demo
result: not_replicable
result_detail: "repo is only the conference slides (no planner code); deck served headless, 40 slides, 25/25 local assets HTTP 200, [demo] RESULT: PASS"
fixes: none needed
image_size: 66 MB
build_minutes: 0.1
work_minutes: 10
date: "2026-12-04"
---

## Summary
The repository is only the reveal.js presentation of the IROS 2022 talk. It contains no
implementation of the kinematic N-ball juggling planner, so the paper's method cannot be
replicated from it (`not_replicable`, method code not included). The slides were containerized
and served headless as a sanity check. The author has a separate public repository with the
method, `https://github.com/kploeger/kinematic_planning_for_nball_toss_juggling` (Python + MuJoCo:
`task_space_juggling.py`, `mujoco_wrappers.py`, `two_cones.xml`), which is not linked from this
repo's README; it would be the target for an actual replication.

## Repository
- `index.html` (40 `<section>` slides), vendored reveal.js `dist/` + `plugin/`, `media/` (SVGs, .mov/.mp4 videos, ~8.7 MB total).
- README only links the GitHub Pages rendering. No build files, no code beyond reveal.js.

## Steps
1. Inspected the tree: only slide assets; grep of links in index.html shows only raw media URLs on this repo and the author's lab page.
2. Listed the author's GitHub repos (`gh api users/kploeger/repos`) and found `kinematic_planning_for_nball_toss_juggling` (Python, last push 2024-08). Out of scope for this entry.
3. Wrote `Dockerfile` (python:3.11-alpine + curl) and `docker/check_slides.sh` (starts `http.server`, curls index.html and every local src/href/data-src). Built in ~5 s, no errors.

## Result
```
[demo] index.html -> 200
[demo] <section> elements (slides): 40
[demo] local assets checked: 25
[demo] RESULT: PASS (presentation only; no planner code in this repo)
```

## How to reproduce
```
git clone -b osrr-replication https://github.com/OpenSourceRoboticsRepos/kploeger__controlling_the_cascade_iros2022_presentation.git
cd kploeger__controlling_the_cascade_iros2022_presentation
docker build --progress=plain -t osrr/kploeger__controlling_the_cascade_iros2022_presentation:demo .
docker run --rm --name osrr_cascade_slides osrr/kploeger__controlling_the_cascade_iros2022_presentation:demo
# to view: add -p 8000:8000 and command: python3 -m http.server 8000 --directory /srv/slides
```

## Limitations / notes
- Only the presentation is checked; nothing of the paper's method runs.
- MathJax and several videos are loaded from external URLs (CDN / github raw), not checked offline.
- Suggest a separate replication of `kploeger/kinematic_planning_for_nball_toss_juggling`.
