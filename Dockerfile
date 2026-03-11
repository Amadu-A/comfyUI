
---

## `Dockerfile`

```dockerfile
FROM nvidia/cuda:12.8.1-cudnn-runtime-ubuntu24.04

ENV DEBIAN_FRONTEND=noninteractive \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    HF_HOME=/root/.cache/huggingface \
    HUGGINGFACE_HUB_CACHE=/root/.cache/huggingface/hub

RUN apt-get update && apt-get install -y \
    git \
    python3 \
    python3-pip \
    python3-venv \
    wget \
    curl \
    ca-certificates \
    libgl1 \
    libglib2.0-0 \
    libsm6 \
    libxext6 \
    libxrender1 \
    ffmpeg \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN git clone https://github.com/Comfy-Org/ComfyUI.git

WORKDIR /app/ComfyUI

RUN python3 -m venv .venv

RUN . .venv/bin/activate && \
    pip install --upgrade pip setuptools wheel && \
    pip install torch torchvision torchaudio && \
    pip install -r requirements.txt && \
    pip install -U huggingface_hub

RUN mkdir -p /app/ComfyUI/models \
    /app/ComfyUI/input \
    /app/ComfyUI/output \
    /app/ComfyUI/user/default/workflows

COPY docker/entrypoint.sh /entrypoint.sh
COPY docker/download_models.sh /download_models.sh
RUN chmod +x /entrypoint.sh /download_models.sh

EXPOSE 8188

ENTRYPOINT ["/entrypoint.sh"]