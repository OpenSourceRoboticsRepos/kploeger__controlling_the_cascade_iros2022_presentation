# Replication container for kploeger/controlling_the_cascade_iros2022_presentation
# (IROS 2022, "Controlling the Cascade: Kinematic Planning for N-ball Toss Juggling").
# This repository is ONLY the reveal.js conference presentation; the planner itself
# is not included (author's separate repo: github.com/kploeger/kinematic_planning_for_nball_toss_juggling).
#
# Build:  docker build --progress=plain -t osrr/kploeger__controlling_the_cascade_iros2022_presentation:demo .
# Check:  docker run --rm --name osrr_cascade_slides osrr/kploeger__controlling_the_cascade_iros2022_presentation:demo
#         (serves the slides headless, checks every local asset returns HTTP 200, prints [demo] RESULT)
# View:   docker run --rm --name osrr_cascade_slides -p 8000:8000 \
#           osrr/kploeger__controlling_the_cascade_iros2022_presentation:demo \
#           python3 -m http.server 8000 --directory /srv/slides
#         then open http://localhost:8000 (MathJax is loaded from a CDN; videos .mov may not play in all browsers)
FROM python:3.11-alpine
RUN apk add --no-cache curl
COPY index.html /srv/slides/index.html
COPY dist /srv/slides/dist
COPY plugin /srv/slides/plugin
COPY media /srv/slides/media
COPY docker/check_slides.sh /usr/local/bin/check_slides.sh
EXPOSE 8000
CMD ["/usr/local/bin/check_slides.sh"]
