# ULTRON Desktop — The Next Level

**Smarter. Stronger. More Personal.** A Windows-first personal AI assistant based on the saved ULTRON V3 journal concept.

## What works in this build

- ULTRON command-center dashboard with Home, AI Console, Memory, Quick Tools, Automation and About sections.
- Chat using OpenRouter (default free model: `google/gemma-3-4b-it:free`) or an OpenAI-compatible local Ollama endpoint.
- Local-first saved memory with add/delete controls; memory is included in the assistant's chat context.
- Browser speech recognition for dictation and speech synthesis for reading the latest reply (browser support required).
- Local CPU/RAM/storage telemetry.
- Explicit quick-action allowlist for YouTube, Google, Windows Notepad and Calculator.
- Original interactive Three.js holographic orb and optional MediaPipe hand gestures at `/orb`.
- Windows launcher that creates the Python environment and starts the local API + Next.js UI.

## Start ULTRON on Windows 10/11

Install **Node.js LTS** and **Python 3.10+**, extract the ZIP, then double-click `start_ultron.bat`. On first run it installs the small Python and Node dependency sets. Open `http://127.0.0.1:3000` in a browser.

The local API is at `http://127.0.0.1:8765` and binds to loopback only. Keep both terminal windows running while using ULTRON.

## Configure AI

1. Open **Settings** in ULTRON.
2. For cloud chat, choose OpenRouter and enter your own API key. The default model is a free-tier model, but provider availability and rate limits can change.
3. For local chat, choose Ollama and enter the model name installed on your PC (default `llama3.2`). Keep Ollama running at `http://127.0.0.1:11434`.

An API key is required for OpenRouter even when selecting a free model. ULTRON stores settings and memory in `%LOCALAPPDATA%\ULTRON\`. The API key is currently stored as a local plain-text config value; protect your Windows account and never share that file.

## Project structure

- `app/`, `components/`, `lib/` — Next.js UI and original Three.js/MediaPipe orb.
- `backend/server.py` — local FastAPI service, AI provider adapter, memory, telemetry and quick actions.
- `integrations/Brahma-Echo/` — untouched upstream Brahma Echo source kept as a separate integration reference, with its original branding and licence.
- `start_ultron.bat` — Windows setup and launcher.

## What is not integrated yet

The Brahma Echo source is present as a separate, unchanged reference. Its full voice pipeline, broad computer/browser automation, Android control, proactive monitors, self-patching and office tools are **not** wired into ULTRON V1. The Automation page marks these as planned rather than pretending they work. Future integrations should be added one capability at a time, with explicit permissions, confirmations and undo support.

## Licence and attribution

The holographic orb is from ULTRON by Sagar Builds and retains its included MIT licence and copyright notice. Brahma Echo is included unchanged under its separate **Brahma Source-Available License**. That licence allows personal/educational use and modification, but restricts public redistribution of modified/rebranded derivatives. Do not remove its branding or notices, and obtain written permission before publicly redistributing modified Brahma Echo code. See `integrations/Brahma-Echo/LICENSE` and `integrations/README.md`.
