#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

TARGETS_FILE="config/build-targets.txt"

if [[ ! -f "$TARGETS_FILE" ]]; then
  echo "Error: file not found: $TARGETS_FILE" >&2
  exit 1
fi

shopt -s nullglob

TARGET_COUNT=0

while IFS= read -r pattern || [[ -n "$pattern" ]]; do
  [[ -z "$pattern" ]] && continue
  [[ "$pattern" == \#* ]] && continue

  for target in $pattern; do
    ./scripts/build.sh "$target"
    TARGET_COUNT=$((TARGET_COUNT + 1))
  done
done < "$TARGETS_FILE"

if [[ "$TARGET_COUNT" -eq 0 ]]; then
  echo "No build targets found."
  exit 0
fi

echo
echo "Built $TARGET_COUNT document(s)."