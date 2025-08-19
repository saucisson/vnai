#!/bin/bash
set -e

CUDA_VERSION=$(nvcc --version | grep "release" | awk '{print $6}' | sed 's/,//')
CUDA_MAJOR=$(echo $CUDA_VERSION | sed 's/^V//' | cut -d. -f1)
CUDA_MINOR=$(echo $CUDA_VERSION | sed 's/^V//' | cut -d. -f2)
echo "CUDA Major: $CUDA_MAJOR, Minor: $CUDA_MINOR"

export EXTRA_INDEX_URL="https://download.pytorch.org/whl/cu${CUDA_MAJOR}${CUDA_MINOR}"

echo "🔊 Creating venv-music..."
pyenv virtualenv-delete --force venv-music
pyenv virtualenv $PYTHON_VERSION venv-music
pyenv shell venv-music
pip install \
    --upgrade \
    --extra-index-url="${EXTRA_INDEX_URL}" \
    torch torchvision torchaudio \
    git+https://github.com/facebookresearch/audiocraft \
    fastapi uvicorn requests pydantic \
    ruff
