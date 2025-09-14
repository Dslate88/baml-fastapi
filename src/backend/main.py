from fastapi import FastAPI
from dotenv import load_dotenv

from backend.api.routes import router as api_router

app = FastAPI("backend for neovim prompting for productivity", version="1.0.0")

load_dotenv()

app.include_router(api_router)

@app.get("/")
def read_root():
    return {"message": "ok"}
