#!/usr/bin/env bash
# Launch the Irodori-TTS Gradio web UI.
#   ./scripts/run.sh              # standard version    -> http://localhost:7860
#   ./scripts/run.sh voicedesign  # VoiceDesign version -> http://localhost:7861
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ENGINE_DIR="$ROOT_DIR/Irodori-TTS"

MODE="${1:-standard}"
case "$MODE" in
  standard)
    APP="gradio_app.py"
    PORT="${PORT:-7860}"
    ;;
  voicedesign)
    APP="gradio_app_voicedesign.py"
    PORT="${PORT:-7861}"
    ;;
  *)
    echo "usage: $0 [standard|voicedesign]" >&2
    exit 1
    ;;
esac

echo "[run] $APP on http://localhost:$PORT"
cd "$ENGINE_DIR"
exec uv run --no-sync python "$APP" --server-port "$PORT"
