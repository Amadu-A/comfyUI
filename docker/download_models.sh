#!/usr/bin/env bash
set -euo pipefail

cd /app/ComfyUI

unset LD_LIBRARY_PATH

. /app/ComfyUI/.venv/bin/activate

if ! command -v hf >/dev/null 2>&1; then
  echo "[ERROR] huggingface CLI (hf) не найден."
  exit 1
fi

if [ -n "${HF_TOKEN:-}" ]; then
  echo "[INFO] Выполняю login в Hugging Face по HF_TOKEN..."
  hf auth login --token "${HF_TOKEN}" || true
fi

mkdir -p /app/ComfyUI/models/checkpoints
mkdir -p /app/ComfyUI/models/diffusion_models
mkdir -p /app/ComfyUI/models/vae
mkdir -p /app/ComfyUI/models/text_encoders
mkdir -p /app/ComfyUI/models/loras
mkdir -p /app/ComfyUI/models/embeddings

download_if_set() {
  local repo_id="$1"
  local filename="$2"
  local local_dir="$3"
  local label="$4"

  if [ -n "${filename}" ]; then
    echo "[INFO] Скачиваю ${label}: repo=${repo_id}, file=${filename}, dir=${local_dir}"
    hf download "${repo_id}" "${filename}" --local-dir "${local_dir}"
  else
    echo "[INFO] ${label}: пропущено"
  fi
}

echo "[INFO] Начинаю скачивание моделей..."

# FLUX diffusion model
download_if_set \
  "${HF_FLUX_REPO_ID:-black-forest-labs/FLUX.1-dev}" \
  "${HF_FLUX_MODEL_FILE:-}" \
  "/app/ComfyUI/models/diffusion_models" \
  "FLUX diffusion model"

# VAE
download_if_set \
  "${HF_FLUX_REPO_ID:-black-forest-labs/FLUX.1-dev}" \
  "${HF_VAE_FILE:-}" \
  "/app/ComfyUI/models/vae" \
  "VAE"

# Text encoder 1
download_if_set \
  "${HF_TEXT_ENCODERS_REPO_ID:-comfyanonymous/flux_text_encoders}" \
  "${HF_TEXT_ENCODER_1_FILE:-}" \
  "/app/ComfyUI/models/text_encoders" \
  "Text encoder 1"

# Text encoder 2
download_if_set \
  "${HF_TEXT_ENCODERS_REPO_ID:-comfyanonymous/flux_text_encoders}" \
  "${HF_TEXT_ENCODER_2_FILE:-}" \
  "/app/ComfyUI/models/text_encoders" \
  "Text encoder 2"

# Checkpoint
download_if_set \
  "${HF_CHECKPOINT_REPO_ID:-}" \
  "${HF_CHECKPOINT_FILE:-}" \
  "/app/ComfyUI/models/checkpoints" \
  "Checkpoint"

# LoRA
download_if_set \
  "${HF_LORA_REPO_ID:-}" \
  "${HF_LORA_FILE:-}" \
  "/app/ComfyUI/models/loras" \
  "LoRA"

# Embedding
download_if_set \
  "${HF_EMBEDDING_REPO_ID:-}" \
  "${HF_EMBEDDING_FILE:-}" \
  "/app/ComfyUI/models/embeddings" \
  "Embedding"

echo "[INFO] Готово."