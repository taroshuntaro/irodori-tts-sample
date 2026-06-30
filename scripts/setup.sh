#!/usr/bin/env bash
# Clone the Irodori-TTS engine and install dependencies for macOS (Apple Silicon).
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ENGINE_DIR="$ROOT_DIR/Irodori-TTS"

# PyTorch backend extra. macOS / CPU = cpu, NVIDIA = cu128, AMD = rocm, Intel = xpu.
EXTRA="${IRODORI_EXTRA:-cpu}"

if [ ! -d "$ENGINE_DIR/.git" ]; then
  echo "[setup] cloning Irodori-TTS into $ENGINE_DIR"
  git clone https://github.com/Aratako/Irodori-TTS.git "$ENGINE_DIR"
else
  echo "[setup] Irodori-TTS already cloned; pulling latest"
  git -C "$ENGINE_DIR" pull --ff-only
fi

echo "[setup] uv sync --extra $EXTRA"
( cd "$ENGINE_DIR" && uv sync --extra "$EXTRA" )

echo "[setup] done. Launch with: ./scripts/run.sh"
