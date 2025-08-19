from fastapi import FastAPI
from pydantic import BaseModel
import requests

app = FastAPI(title="Generator Service")


class StoryRequest(BaseModel):
    prompt: str


@app.post("/generate_story")
def generate_story(req: StoryRequest):
    # Appel test du service LLM
    llm_resp = requests.post(
        "http://127.0.0.1:8001/generate", json={"prompt": req.prompt}
    ).json()
    return {"llm_generated_text": llm_resp["generated_text"]}
