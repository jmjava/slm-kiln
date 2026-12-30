#!/usr/bin/env bash
# Clone liberation-data/kiln next to this repo's build (not committed).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DEST="${KILN_HOME:-$ROOT/vendor/kiln}"
# Pin last commit whose settings still include kiln-llama (main tracks Fornax/fornax-llama).
PIN="${KILN_PIN:-651521a5875ba0333d90a41a1431454c6a80c256}"

if [[ -d "$DEST/.git" ]]; then
  echo "Updating $DEST @ $PIN"
  git -C "$DEST" fetch --depth 1 origin "$PIN"
  git -C "$DEST" checkout --detach "origin/$PIN" 2>/dev/null || git -C "$DEST" checkout "$PIN"
else
  echo "Cloning liberation-data/kiln → $DEST"
  mkdir -p "$(dirname "$DEST")"
  git clone --depth 1 --branch "$PIN" https://github.com/liberation-data/kiln.git "$DEST"
fi

git -C "$DEST" rev-parse --short HEAD
echo "Next: (cd \"$DEST\" && native/build.sh vulkan)   # Halo / AMD Vulkan"
echo "Then:  ./gradlew run --args='<model-id> \"your prompt\"'"
