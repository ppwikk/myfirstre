#!/usr/bin/env bash
# Downloads the MediaPipe runtime and pose models next to index.html.
set -euo pipefail
cd "$(dirname "$0")"
V=1.2.3
tmp=$(mktemp -d)
(cd "$tmp" && npm pack "@mediapipe/tasks-vision@$V" >/dev/null && tar xzf mediapipe-tasks-vision-$V.tgz)
mkdir -p wasm models
cp "$tmp/package/vision_bundle.mjs" .
cp "$tmp/package/wasm/vision_wasm_internal.js" "$tmp/package/wasm/vision_wasm_internal.wasm" wasm/
for m in full lite; do
  curl -sSL -o "models/pose_$m.task" "https://storage.googleapis.com/mediapipe-models/pose_landmarker/pose_landmarker_$m/float16/latest/pose_landmarker_$m.task"
  base64 -w0 "models/pose_$m.task" > "models/pose_$m.b64.txt"
done
rm -rf "$tmp"
