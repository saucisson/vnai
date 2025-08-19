from fastapi import FastAPI
from pydantic import BaseModel

from diffusers import AudioLDMPipeline
import torch
import scipy.io.wavfile as wavfile

app = FastAPI(title="SFX Service")

# ---------- MODELS ----------
audio_pipe = AudioLDMPipeline.from_pretrained(
    "cvssp/audioldm2", torch_dtype=torch.float16
).to("cuda")


# ---------- SCHEMAS ----------
class TextInput(BaseModel):
    text: str


# ---------- ROUTES ----------
@app.post("/sfx")
def generate_sound(input: TextInput):
    audio = audio_pipe(input.text).audios[0]
    output_path = "sound_output.wav"
    wavfile.write(output_path, rate=16000, data=audio)
    return {"file": output_path}


# curl -X POST "http://127.0.0.1:8003/sfx" -H "Content-Type: application/json" -d '{"text":"Sound of rain and thunder"}'
