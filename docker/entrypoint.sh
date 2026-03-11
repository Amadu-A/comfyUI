#!/usr/bin/env bash
set -e

cd /app/ComfyUI

# Убираем системный LD_LIBRARY_PATH, чтобы PyTorch не подхватывал
# несовместимые cuDNN / CUDA библиотеки с хоста.
unset LD_LIBRARY_PATH

mkdir -p /app/ComfyUI/models
mkdir -p /app/ComfyUI/input
mkdir -p /app/ComfyUI/output
mkdir -p /app/ComfyUI/user/default/workflows

if [ -n "${HF_TOKEN}" ]; then
  echo "Hugging Face token provided. Logging in..."
  . /app/ComfyUI/.venv/bin/activate
  hf auth login --token "${HF_TOKEN}" || true
fi

. /app/ComfyUI/.venv/bin/activate

exec python main.py ${CLI_ARGS:-"--listen 0.0.0.0 --port 8188"}