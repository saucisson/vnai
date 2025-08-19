from fastapi import FastAPI
from pydantic import BaseModel

from TTS.api import TTS


app = FastAPI(title="Speech Service")

# ---------- MODELS ----------
tts = TTS("tts_models/fr/css10/vits")


# ---------- SCHEMAS ----------
class TextInput(BaseModel):
    text: str


# ---------- ROUTES ----------
@app.post("/speech")
def generate_tts(input: TextInput):
    output_path = "tts_output.wav"
    tts.tts_to_file(text=input.text, file_path=output_path)
    return {"file": output_path}


# curl -X POST "http://127.0.0.1:8003/speech" -H "Content-Type: application/json" -d '{"text":"Hello world, this is a test."}'
