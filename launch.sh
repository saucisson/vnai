#! /usr/bin/env bash

pyenv activate venv-background; uvicorn vnai.background.app:app --reload --port 8001
pyenv activate venv-generator; uvicorn vnai.generator.app:app --reload --port 8002
pyenv activate venv-llm; uvicorn vnai.llm.app:app --reload --port 8003
pyenv activate venv-music; uvicorn vnai.music.app:app --reload --port 8004
pyenv activate venv-sfx; uvicorn vnai.sfx.app:app --reload --port 8005
pyenv activate venv-speech; uvicorn vnai.speech.app:app --reload --port 8006
pyenv activate venv-sprite; uvicorn vnai.sprite.app:app --reload --port 8007
