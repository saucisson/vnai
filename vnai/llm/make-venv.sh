#!/bin/bash
set -e

CUDA_VERSION=$(nvcc --version | grep "release" | awk '{print $6}' | sed 's/,//')
CUDA_MAJOR=$(echo $CUDA_VERSION | sed 's/^V//' | cut -d. -f1)
CUDA_MINOR=$(echo $CUDA_VERSION | sed 's/^V//' | cut -d. -f2)
echo "CUDA Major: $CUDA_MAJOR, Minor: $CUDA_MINOR"

export EXTRA_INDEX_URL="https://download.pytorch.org/whl/cu${CUDA_MAJOR}${CUDA_MINOR}"

echo "🚀 Creating de venv-llm..."
pyenv virtualenv-delete --force venv-llm
pyenv virtualenv $PYTHON_VERSION venv-llm
pyenv shell venv-llm
pip install \
    --upgrade \
    --extra-index-url="${EXTRA_INDEX_URL}" \
    pip wheel setuptools \
    torch torchvision torchaudio \
    transformers accelerate \
    fastapi uvicorn requests pydantic \
    ruff
pip install gptqmodel --no-build-isolation
