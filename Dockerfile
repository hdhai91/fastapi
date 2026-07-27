FROM python:3.14-slim AS base

ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=on

WORKDIR /api

FROM base AS builder
RUN python -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# dev
FROM base AS development
ENV PIP_NO_CACHE_DIR=off \
    ENVIRONMENT=development \
    DEBUG=True
COPY --from=builder /opt/venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH" \
    PYTHONPATH="/api"
COPY . .
EXPOSE 8000
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000", "--reload"]

# test
FROM base AS testing
ENV PIP_NO_CACHE_DIR=off \
    ENVIRONMENT=testing \
    DEBUG=False
COPY --from=builder /opt/venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH" \
    PYTHONPATH="/api"
RUN pip install pytest httpx2 pytest-html
COPY . .
EXPOSE 8000

# prod
FROM base AS production
ENV PIP_NO_CACHE_DIR=on \
    ENVIRONMENT=production \
    DEBUG=False
COPY --from=builder /opt/venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH" \    
    PYTHONPATH="/api"
COPY ./app ./app
RUN useradd -u 8888 appuser && chown -R appuser:appuser /api
USER appuser
EXPOSE 8000
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
