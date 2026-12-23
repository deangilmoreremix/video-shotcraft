#!/usr/bin/env bash
# Make the sample clip that demos/ui-entrance/clipcard-looping/ClipCardLooping.tsx plays.
# The demo needs a real mp4 at <project>/public/clips/clipcard-demo.mp4 (see demos/README.md "ClipCard").
# This draws one with ffmpeg: a 2 s, 30 fps, 400x400 test pattern with a 440 Hz tone (the tone makes the
# muted=false loop case audible). About 60 KB; no third-party footage, so no licence question.
# Usage: assets/scripts/make-clipcard-sample.sh [project-dir]   (default: current directory)
set -euo pipefail
command -v ffmpeg >/dev/null || { echo "ffmpeg is required" >&2; exit 1; }
out="${1:-.}/public/clips/clipcard-demo.mp4"
mkdir -p "$(dirname "$out")"
ffmpeg -loglevel error -y \
  -f lavfi -i "testsrc2=size=400x400:rate=30:duration=2" \
  -f lavfi -i "sine=frequency=440:duration=2" \
  -c:v libx264 -pix_fmt yuv420p -crf 32 -preset veryslow \
  -c:a aac -b:a 48k -shortest -movflags +faststart "$out"
echo "wrote $out"
