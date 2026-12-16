#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
P="$ROOT/projects/mail-the-kid"
FH="${FACELESS_HOME:-$HOME/.faceless-shorts}"
PY="$FH/venv/bin/python"; [ -x "$PY" ] || PY="$FH/venv/Scripts/python.exe"
[ -x "$PY" ] || { echo "Run bash scripts/setup.sh first." >&2; exit 2; }
cd "$P"
"$PY" "$ROOT/engine/scripts/voice.py" .
"$PY" "$ROOT/engine/scripts/words.py" .
node tools/capture.mjs check
node tools/capture.mjs cues
"$PY" tools/mix.py .
node tools/capture.mjs sheet review/contact-sheet.jpg 0.5 9
node tools/capture.mjs video renders/tall-tale-35s.mp4 0 35
ffprobe -v error -show_entries format=duration -of default=noprint_wrappers=1 renders/tall-tale-35s.mp4
echo "Rendered: $P/renders/tall-tale-35s.mp4"
