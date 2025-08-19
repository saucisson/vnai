#!/bin/bash
set -e

CUDA_VERSION=$(nvcc --version | grep "release" | awk '{print $6}' | sed 's/,//')
CUDA_MAJOR=$(echo $CUDA_VERSION | sed 's/^V//' | cut -d. -f1)
CUDA_MINOR=$(echo $CUDA_VERSION | sed 's/^V//' | cut -d. -f2)
echo "CUDA Major: $CUDA_MAJOR, Minor: $CUDA_MINOR"

export EXTRA_INDEX_URL="https://download.pytorch.org/whl/cu${CUDA_MAJOR}${CUDA_MINOR}"

echo "🔊 Création de venv-speech..."
pyenv virtualenv-delete --force venv-speech
pyenv virtualenv $PYTHON_VERSION venv-speech
pyenv shell venv-speech
pip install \
    --upgrade \
    --extra-index-url="${EXTRA_INDEX_URL}" \
    torch torchvision torchaudio \
    git+https://github.com/coqui-ai/TTS \
    transformers==4.37.0 \
    fastapi uvicorn requests pydantic \
    ruff
