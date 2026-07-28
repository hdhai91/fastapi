from fastapi import FastAPI, HTTPException
from app.core.config import setting

if setting.ENVIRONMENT == "production":
    app = FastAPI(
        title="FastAPI Starter",
        description="A minimal FastAPI starter project scaffolded in this workspace.",
        version="1.1.1",
        docs_url=None,
        redoc_url=None,
        openapi_url=None,
    )
else:
    app = FastAPI(
        title="FastAPI Starter",
        description="A minimal FastAPI starter project scaffolded in this workspace.",
        version="1.1.1",
    )

@app.get("/")
async def read_root():
    return {"message": "Hello FastAPI"}

@app.get("/health")
async def read_health():
    status = []
    try:
        from app.core.database import test_connection
        test_connection()
        status.append({"database": "ok"})   
    except Exception:
        raise HTTPException(status_code=500, detail="Database connection failed.")

    return {"status": status}    