# fastapi

A minimal FastAPI starter project scaffolded in this workspace.

## Setup

Install dependencies:

```bash
python3 -m pip install -r requirements.txt
```

## Run

Start the app with Uvicorn:

```bash
uvicorn app.main:app --reload
```

Open `http://127.0.0.1:8000` in your browser.

## Endpoints

- `GET /` — returns `{ "message": "Hello FastAPI" }`
- `GET /health` — returns `{ "status": "ok" }`

## Tests

Run the test suite with:

```bash
pytest
```