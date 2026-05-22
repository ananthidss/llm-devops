#!/bin/sh
set -e

MODEL_PATH="${MODEL_PATH:-$(find "$MODEL_DIR" -name '*.gguf' | head -n 1)}"

if [ -z "$MODEL_PATH" ]; then
  echo "No GGUF model found inside $MODEL_DIR"
  exit 1
fi

echo "Starting llama.cpp server..."
echo "Model: $MODEL_PATH"
echo "Alias: $MODEL_ALIAS"
echo "Host: $HOST"
echo "Port: $PORT"
echo "Context: $CTX_SIZE"

exec /usr/local/bin/llama-server \
  -m "$MODEL_PATH" \
  --host "$HOST" \
  --port "$PORT" \
  -c "$CTX_SIZE" \
  -n "$N_PREDICT" \
  --alias "$MODEL_ALIAS" \
  --jinja \
  --chat-template-kwargs '{"enable_thinking":false}' \
  "$@"