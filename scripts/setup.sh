#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ENGINE="$ROOT/engine"
export FACELESS_HOME="${FACELESS_HOME:-$HOME/.faceless-shorts}"
export PATH="$HOME/.local/bin:$PATH"
fail=0
say(){ printf '%-14s %s\\n' "$1" "$2"; }
major(){ printf '%s' "$1" | sed 's/^v//' | cut -d. -f1; }
if command -v node >/dev/null && [ "$(major "$(node -v)")" -ge 22 ]; then say node "$(node -v)"; else say node "MISSING: install Node.js 22+ from https://nodejs.org/"; fail=1; fi
PYBIN=""
for c in python python3 py; do
 if command -v "$c" >/dev/null 2>&1 && "$c" -c 'import sys; raise SystemExit(0 if sys.version_info >= (3,10) else 1)' >/dev/null 2>&1; then PYBIN="$c"; break; fi
done
if [ -n "$PYBIN" ]; then say python "$("$PYBIN" --version 2>&1)"; else say python "MISSING: install Python 3.10+ from https://python.org/downloads/"; fail=1; fi
if command -v ffmpeg >/dev/null && command -v ffprobe >/dev/null; then say ffmpeg "$(ffmpeg -version | head -1)"; else say ffmpeg "MISSING: install FFmpeg and add bin to PATH"; fail=1; fi
CH="${CHROME:-}"
for p in "$CH" "/c/Program Files/Google/Chrome/Application/chrome.exe" "/c/Program Files (x86)/Google/Chrome/Application/chrome.exe" "/c/Program Files (x86)/Microsoft/Edge/Application/msedge.exe" "/mnt/c/Program Files/Google/Chrome/Application/chrome.exe" /usr/bin/google-chrome /usr/bin/chromium /usr/bin/chromium-browser; do
 [ -n "$p" ] && [ -x "$p" ] && CH="$p" && break
done
if [ -n "$CH" ]; then export CHROME="$CH"; say browser "$CH"; else say browser "MISSING: install Chrome or Edge"; fail=1; fi
if [ "$fail" -ne 0 ]; then echo; echo 'Install missing prerequisites, reopen Git Bash, and rerun this script.'; exit 2; fi
mkdir -p "$FACELESS_HOME"
VENV="$FACELESS_HOME/venv"
if [ ! -x "$VENV/bin/python" ] && [ ! -x "$VENV/Scripts/python.exe" ]; then
 if command -v uv >/dev/null 2>&1; then uv venv --python 3.11 "$VENV" || uv venv "$VENV"; else "$PYBIN" -m venv "$VENV"; fi
fi
PY="$VENV/bin/python"; [ -x "$PY" ] || PY="$VENV/Scripts/python.exe"
"$PY" -m pip install --upgrade pip
"$PY" -m pip install numpy scipy kokoro-onnx faster-whisper
"$PY" "$ENGINE/scripts/voice.py" --download
"$PY" -c "from faster_whisper import WhisperModel; WhisperModel('small.en', device='cpu', compute_type='int8'); print('Whisper small.en ready')"
echo 'SETUP COMPLETE — Kokoro voice and Whisper small.en are cached locally.'
