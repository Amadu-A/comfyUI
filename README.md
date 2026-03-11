# comfyUI
comfyUI uncensored

# ComfyUI Installer

Готовый шаблон для локального запуска **ComfyUI** через Docker Compose с NVIDIA GPU, отдельными volume-папками для:

- `models/` — модели, LoRA, text encoders, VAE, embeddings и т.д.
- `workflows/` — ваши workflow JSON-файлы
- `output/` — сгенерированные изображения
- `input/` — входные изображения

Проект рассчитан на Linux + Docker + NVIDIA Container Toolkit.

---

## 1. Структура проекта

```text
comfyUI/
├── Dockerfile
├── docker-compose.yml
├── .env.example
├── README.md
├── docker/
│   └── entrypoint.sh
├── models/
├── workflows/
├── input/
└── output/