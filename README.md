# fastapi

A minimal FastAPI starter project scaffolded in this workspace.

## Dev
```bash
docker compose -f docker-compose.dev.yml build
docker compose -f docker-compose.dev.yml up -d
```

## Test
```bash
docker compose -f docker-compose.test.yml up --build --abort-on-container-exit --exit-code-from fastapi-test
```

## Prod
```bash
docker compose -f docker-compose.prod.yml up -d --build
```