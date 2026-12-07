#!/usr/bin/env bash
# Turns any video or GIF into a light ChatSkin library loop + preview.
# Usage:  ./make-loop.sh input.mp4 my-loop-id [seconds]
# Needs ffmpeg (Windows: winget install ffmpeg  ·  Mac: brew install ffmpeg).
set -euo pipefail
in="$1"; id="$2"; secs="${3:-15}"
mkdir -p media thumbs
# 1080p, no sound, ~15 s, WebM (VP9): usually 3–8 MB
ffmpeg -y -i "$in" -t "$secs" -an -vf "scale=-2:'min(1080,ih)',fps=30" \
  -c:v libvpx-vp9 -b:v 0 -crf 36 -row-mt 1 -deadline good "media/$id.webm"
# small preview picture for the gallery (320 px wide)
ffmpeg -y -ss 1 -i "media/$id.webm" -frames:v 1 -vf "scale=320:-2" "thumbs/$id.webp"
ls -lh "media/$id.webm" "thumbs/$id.webp"
echo "Now add this to library.json \"items\":"
echo "  { \"id\": \"$id\", \"name\": \"Your Name Here\", \"category\": \"Calm\", \"type\": \"video\", \"src\": \"media/$id.webm\", \"thumb\": \"thumbs/$id.webp\", \"credit\": \"Who made it + licence\" }"
