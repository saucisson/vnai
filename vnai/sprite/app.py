from fastapi import FastAPI
from pydantic import BaseModel
from diffusers import StableDiffusionPipeline
import torch
import base64
from io import BytesIO

app = FastAPI(title="Image Character Service")

# Modèle spécialisé pour personnages/avatars
pipe = StableDiffusionPipeline.from_pretrained(
    "hakurei/waifu-diffusion",
    torch_dtype=torch.float16,
).to("cuda")


class PromptRequest(BaseModel):
    prompt: str
    width: int = 512
    height: int = 512


@app.post("/character")
def generate_character(req: PromptRequest):
    image = pipe(req.prompt, width=req.width, height=req.height).images[0]
    buffered = BytesIO()
    image.save(buffered, format="PNG")
    img_str = base64.b64encode(buffered.getvalue()).decode()
    return {"image_base64": img_str}


# curl -X POST "http://localhost:8000/character" -H "Content-Type: application/json" -d '{"prompt":"jeune magicienne avec robe bleue et chapeau pointu, sourire confiant"}'
