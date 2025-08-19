#!/bin/bash
set -e

# --------------------------
# 0️⃣ Install dependencies
# --------------------------
sudo apt update
sudo apt install -y \
    build-essential \
    curl \
    git \
    make \
    wget \
    libssl-dev \
    zlib1g-dev \
    libbz2-dev \
    libreadline-dev \
    libsqlite3-dev \
    llvm \
    libncurses5-dev \
    libncursesw5-dev \
    xz-utils \
    tk-dev \
    libxml2-dev \
    libxmlsec1-dev \
    libffi-dev \
    liblzma-dev \
    ffmpeg \
    libsndfile1 \
    nvidia-cuda-toolkit

# --------------------------
# 1️⃣ Install pyenv
# --------------------------
if ! command -v pyenv &> /dev/null
then
    echo "🔹 pyenv non trouvé, installation..."
    curl https://pyenv.run | bash

    # Ajouter pyenv au shell
    export PATH="$HOME/.pyenv/bin:$PATH"
    eval "$(pyenv init --path)"
    eval "$(pyenv virtualenv-init -)"
else
    export PYENV_ROOT="${HOME}/.pyenv"
    export PATH="${HOME}/.pyenv/bin:${PATH}"
    eval "$(pyenv init - bash)"
    eval "$(pyenv virtualenv-init -)"
fi

# --------------------------
# 2️⃣ Install Python 3.11
# --------------------------
PYTHON_VERSION=3.11.6

if ! pyenv versions --bare | grep -q "^${PYTHON_VERSION}$"; then
    echo "🔹 Installation de Python $PYTHON_VERSION via pyenv..."
    pyenv install $PYTHON_VERSION
fi

# --------------------------
# 4️⃣ Create venvs
# --------------------------

source vnai/background/make-venv.sh
# exec vnai/generator/make-venv.sh
source vnai/llm/make-venv.sh
source vnai/music/make-venv.sh
source vnai/sfx/make-venv.sh
source vnai/speech/make-venv.sh
source vnai/sprite/make-venv.sh
