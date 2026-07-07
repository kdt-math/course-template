#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 path/to/document.tex" >&2
  exit 1
fi

SOURCE="${1#./}"

if [[ ! -f "$SOURCE" ]]; then
  echo "Error: file not found: $SOURCE" >&2
  exit 1
fi

if [[ "$SOURCE" != *.tex ]]; then
  echo "Error: build target must be a .tex file: $SOURCE" >&2
  exit 1
fi

SOURCE_DIR="$(dirname "$SOURCE")"
SOURCE_NAME="$(basename "$SOURCE" .tex)"

BUILD_DIR="$ROOT_DIR/build/$SOURCE_DIR/$SOURCE_NAME"
OUTPUT_DIR="$ROOT_DIR/output/$SOURCE_DIR"

mkdir -p "$BUILD_DIR"
mkdir -p "$OUTPUT_DIR"

echo "Building $SOURCE"
echo "  build:  ${BUILD_DIR#$ROOT_DIR/}"
echo "  output: ${OUTPUT_DIR#$ROOT_DIR/}"

latexmk \
  -pdf \
  -auxdir="$BUILD_DIR" \
  -outdir="$OUTPUT_DIR" \
  "$SOURCE"

echo "Created output/$SOURCE_DIR/$SOURCE_NAME.pdf"