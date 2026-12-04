#!/bin/sh
# Serve the reveal.js presentation and check that index.html and every
# locally referenced asset is served (HTTP 200). Headless, self-terminating.
cd /srv/slides
python3 -m http.server 8000 >/tmp/http.log 2>&1 &
sleep 1
fail=0; n=0
code=$(curl -s -o /dev/null -w '%{http_code}' http://localhost:8000/index.html)
echo "[demo] index.html -> $code"; [ "$code" = 200 ] || fail=1
nslides=$(grep -c '<section' index.html)
echo "[demo] <section> elements (slides): $nslides"
for f in $(grep -oE '(src|href|data-src)="[^"]+"' index.html | sed -E 's/.*="([^"]+)"/\1/' | grep -v '^http' | grep -v '^#' | sort -u); do
  n=$((n+1))
  c=$(curl -s -o /dev/null -w '%{http_code}' "http://localhost:8000/$f")
  [ "$c" = 200 ] || { echo "[demo] MISSING $f ($c)"; fail=1; }
done
echo "[demo] local assets checked: $n"
if [ "$fail" = 0 ]; then echo "[demo] RESULT: PASS (presentation only; no planner code in this repo)"; else echo "[demo] RESULT: FAIL"; exit 1; fi
