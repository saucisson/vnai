from fastapi import FastAPI
from pydantic import BaseModel

from audiocraft.models import MusicGen

app = FastAPI(title="Music Service")

# ---------- MODELS ----------
music_model = MusicGen.get_pretrained("small")


# ---------- SCHEMAS ----------
class TextInput(BaseModel):
    text: str


# ---------- ROUTES ----------
@app.post("/music")
def generate_music(input: TextInput):
    wav = music_model.generate([input.text], progress=True)
    output_path = "music_output.wav"
    music_model.save_wav(wav[0], output_path)
    return {"file": output_path}


# curl -X POST "http://127.0.0.1:8003/music" -H "Content-Type: application/json" -d '{"text":"Happy upbeat background music with acoustic guitar"}'
