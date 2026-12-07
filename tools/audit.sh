#!/bin/bash
# Axe, overflow, screenshots (320, 375, 768, 1280; es and en) and Lighthouse mobile. Docker only.
# Tools are installed inside the throwaway container, nothing on the host: playwright 1.49.1, axe-core 4.10.2, lighthouse 12.2.1.
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p docs/screenshots
docker run --rm --ipc=host -v "$PWD":/site:ro -v "$PWD/docs/screenshots":/out \
  -v /home/brian/claude-worktrees/shots/paper-out:/work/paper-out:ro \
  mcr.microsoft.com/playwright:v1.49.1-noble bash -c '
    set -e; mkdir /tmp/a && cd /tmp/a && npm init -y >/dev/null && npm i --silent --no-audit --no-fund playwright@1.49.1 axe-core@4.10.2 lighthouse@12.2.1 >/dev/null 2>&1
    mkdir -p /work && ln -s /tmp/a/node_modules /work/node_modules
    cp /site/tools/audit.js /site/tools/lh.js . && node audit.js; code=$?; node lh.js; chown -R '"$(id -u):$(id -g)"' /out; exit $code'
mv docs/screenshots/og-image.png og-image.png
for f in favicon-32.png apple-touch-icon.png icon-192.png icon-512.png; do mv docs/screenshots/$f . ; done
