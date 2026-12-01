#!/usr/bin/env bash
# Record README clips of lt from the demo backend (no device, no network):
# every VHS tape in assets/tools (demo.tape, chat.tape, palette.tape),
# and a dark variant of each *-light clip.
#
#   scripts/record-tapes.sh            (from the repo root)
#
# Needs cargo, vhs and gifsicle (brew install vhs gifsicle). Every tape runs
# `lt --demo` with a throwaway LT_DATA_DIR and LIGUS_SECRET_BACKEND=file.
set -euo pipefail

# Run from the repository root
cd "$(dirname "$0")/.."

# Check required tools
for tool in cargo vhs gifsicle; do
  command -v "$tool" >/dev/null || { echo "$tool not found (brew install vhs gifsicle)" >&2; exit 3; }
done

# Build the binary
cargo build --locked --quiet

# Temporary directory for dark theme tapes
TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

# Dark theme line from the demo tape
DARK_THEME=$(grep '^Set Theme' assets/tools/demo.tape)

# Process each tape
for tape in assets/tools/*.tape; do
  echo "recording $tape"
  vhs "$tape" >/dev/null

  if grep -q -- '--theme light' "$tape"; then
    base=$(basename "$tape" .tape)
    dark_tape="$TMP_DIR/${base}-dark.tape"
    sed -e 's/--theme light/--theme dark/' -e 's/-light\.gif/-dark.gif/' "$tape" |
      awk -v t="$DARK_THEME" '/^Set Theme/ {print t; next} {print}' > "$dark_tape"

    echo "recording $tape (dark)"
    vhs "$dark_tape" >/dev/null
  fi
done

# Optimize all GIFs generated for the README
for gif in assets/lt-*.gif; do
  gifsicle -O3 --lossy=30 -b "$gif"
done

# Show file sizes for reference
ls -l assets/lt-*.gif | awk '{print $5, $9}'

echo "Look at every frame before you commit: demo data only."

