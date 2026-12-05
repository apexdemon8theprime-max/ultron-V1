# ULTRON Desktop — integrated foundation

A Windows-first personal assistant project combining the holographic Three.js orb from **ULTRON by Sagar Builds** with a new local API and selected architectural ideas from **Brahma Echo**. The original orb is available at `/orb`.

## First release features

- Dark red/black ULTRON command-center dashboard based on the saved journal concepts.
- AI chat through OpenRouter or a local Ollama-compatible endpoint.
- Local-first memory stored in `%LOCALAPPDATA%\ULTRON\memory.json`.
- Settings stored in `%LOCALAPPDATA%\ULTRON\config.json`.
- Browser speech-to-text (where supported) and speech synthesis for the latest reply.
- Explicit Windows quick-action allowlist: Notepad, Calculator, YouTube and Google.
- Live CPU, RAM and storage telemetry from the local API.
- Original Three.js orb and optional MediaPipe hand gesture controls at `/orb`.

## Run on Windows 10/11

Requirements: Node.js LTS and Python 3.10+.

1. Extract this ZIP to a normal folder (not inside Program Files).
2. Double-click `start_ultron.bat`.
3. Open `http://localhost:3000` if it does not open automatically.
4. Open Settings and configure OpenRouter, or choose Ollama and run an OpenAI-compatible local server.

The API listens only on `127.0.0.1:8765`. The browser UI listens on `127.0.0.1:3000`.

## Provider setup

- **OpenRouter:** create an API key in your OpenRouter account, choose OpenRouter in Settings, and paste the key. The key is stored in the current Windows user's `%LOCALAPPDATA%\ULTRON\config.json`; protect your Windows account.
- **Ollama:** install and run Ollama locally, pull a model, select Ollama in Settings, and set the model name (default `llama3.2`). Default endpoint: `http://127.0.0.1:11434/v1`.

## Architecture

- `app/` — Next.js dashboard and original orb route.
- `components/JarvisOrb.tsx`, `lib/orbScene.ts`, `lib/handTracker.ts` — original holographic orb implementation.
- `backend/server.py` — local FastAPI service, provider adapter, local memory, telemetry and explicit quick-action allowlist.
- `backend/requirements.txt` — small runtime dependency set.
- `integrations/brahma_echo_reference/` — selected Brahma Echo modules retained as reference/integration source; not imported or automatically executed by the first release.

## Safety and current limitations

This is an early integration build, not a finished autonomous agent. It does not yet import Brahma Echo's full voice pipeline, broad desktop automation, self-patching, Android control, or cloud sync. Those modules have dependencies and permissions that need to be integrated and tested individually. ULTRON V1 deliberately does not expose arbitrary shell execution, file deletion, messaging, shutdown, or unrestricted mouse/keyboard control. API keys are local configuration, not encrypted vault storage. Do not commit `config.json` or share it.

## Licences and attribution

The orb source is from `ultron-by-sagar-builds` and is distributed under its included MIT licence. Brahma Echo source modules are retained in the integration reference folder with their original licence and notices. Review the upstream licence before redistributing modified versions.
