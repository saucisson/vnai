#!/bin/bash
set -e

CUDA_VERSION=$(nvcc --version | grep "release" | awk '{print $6}' | sed 's/,//')
CUDA_MAJOR=$(echo $CUDA_VERSION | sed 's/^V//' | cut -d. -f1)
CUDA_MINOR=$(echo $CUDA_VERSION | sed 's/^V//' | cut -d. -f2)
echo "CUDA Major: $CUDA_MAJOR, Minor: $CUDA_MINOR"

export EXTRA_INDEX_URL="https://download.pytorch.org/whl/cu${CUDA_MAJOR}${CUDA_MINOR}"

echo "🖼️  Creating venv-background..."
pyenv virtualenv-delete --force venv-background
pyenv virtualenv $PYTHON_VERSION venv-background
pyenv shell venv-background
pip install \
    --upgrade \
    --extra-index-url="${EXTRA_INDEX_URL}" \
    pip wheel setuptools \
    torch torchvision torchaudio \
    diffusers==0.27.2 accelerate==0.28.0 transformers==4.37.0 safetensors \
    fastapi uvicorn requests pydantic \
    ruff
