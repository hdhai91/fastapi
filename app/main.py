from fastapi import FastAPI

app = FastAPI(
    title="FastAPI Starter",
    description="A simple FastAPI project scaffolded in the workspace.",
    version="1.1.1",
)

@app.get("/")
async def read_root():
    return {"message": "Hello FastAPI"}