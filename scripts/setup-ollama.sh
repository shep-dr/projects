#!/bin/bash
# Helper to prepare Ollama (local LLM) for MailPriority
# Usage: ./scripts/setup-ollama.sh [model] [--apply]
# Example: ./scripts/setup-ollama.sh llama2 --apply

set -euo pipefail
MODEL_ARG=${1:-}
APPLY=${2:-}

MODEL=${MODEL_ARG:-${OLLAMA_MODEL:-llama2}}
OLAMA_URL_DEFAULT="http://127.0.0.1:11434"

echo "== MailPriority Ollama setup helper =="

if ! command -v ollama >/dev/null 2>&1; then
  echo "ollama not found in PATH. Install instructions:"
  echo "  macOS (Homebrew): brew install ollama"
  echo "  See: https://ollama.com/docs/get-started"
  exit 1
fi

echo "Found ollama binary: $(command -v ollama)"

echo "Pulling model: $MODEL"
if ollama list | grep -q "\b$MODEL\b"; then
  echo "Model $MODEL already present"
else
  echo "Running: ollama pull $MODEL"
  ollama pull "$MODEL"
fi

echo "Model pulled. Example run (interactive):"
echo "  ollama run $MODEL --prompt \"Hello world\""

echo "To expose Ollama to MailPriority, set these environment variables in your shell profile (e.g. ~/.zprofile or ~/.zshrc):"
echo "  export OLAMA_URL=${OLAMA_URL_DEFAULT}"
echo "  export OLAMA_MODEL=${MODEL}"

echo "If you want this script to append them to ~/.zprofile, run with --apply as the second argument."

if [ "$APPLY" = "--apply" ]; then
  PROFILE="$HOME/.zprofile"
  echo "Appending to $PROFILE"
  cat >> "$PROFILE" <<EOF
# MailPriority Ollama settings
export OLAMA_URL=${OLAMA_URL_DEFAULT}
export OLAMA_MODEL=${MODEL}
EOF
  echo "Appended. Reload your shell or run: source $PROFILE"
fi

echo "Done. Start MailPriority backend with your venv active, then run Analyze in the app."
