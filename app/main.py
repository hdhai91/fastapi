from fastapi import FastAPI

app = FastAPI(
    title="FastAPI Starter",
    description="A simple FastAPI project scaffolded in the workspace.",
    version="0.1.0",
)

@app.get("/")
async def read_root():
    return {"message": "Hello FastAPI"}

@app.get("/health")
async def health_check():
    return {"status": "ok"}
