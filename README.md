# Faceless Shorts Engine

This repository contains the supplied faceless-shorts engine, a Tall Tale 3D test project, and Windows-first setup scripts.

## Requirements

- Node.js 22+ (capture/render runner)
- Python 3.10+ (Kokoro TTS, audio processing, Whisper alignment)
- FFmpeg + ffprobe (final MP4/audio mix/contact sheets)
- Google Chrome or Microsoft Edge (headless browser capture)
- About 1 GB of first-run model downloads: Kokoro-82M ONNX + voice pack, Whisper small.en

## Windows setup

1. Install Git for Windows (Git Bash) and confirm `winget` is available.
2. Clone this repository and open Git Bash in the cloned folder.
3. Run `scripts\\install-windows-prereqs.cmd` once. It installs Node.js LTS, Python 3.11, FFmpeg and Chrome through winget; approve the Windows prompts.
4. Close and reopen Git Bash.
5. Run `bash scripts/setup.sh` to create an isolated Python environment and download the free Kokoro voice and Whisper small.en model.
6. Run `bash scripts/render-test.sh` to synthesize narration, align word captions, render the Tall Tale test, and create a contact sheet.

Models are cached under `~/.faceless-shorts/` and are not committed to Git. Setup and rendering use local open-source packages/models; no API keys are required.

## Test project

`projects/mail-the-kid/` is based on the supplied Tall Tale 3D project. Its narration has been shortened and the render command exports a 35-second vertical MP4. Review `projects/mail-the-kid/script.json` and verify source facts before publishing.

## GitHub Actions

The workflow validates JSON, JavaScript syntax, and shell syntax on pushes and pull requests. Model downloads and full rendering are local to avoid repeated large downloads in CI.
