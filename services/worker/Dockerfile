FROM python:3.13-slim

WORKDIR /app

RUN pip install --no-cache-dir uv

COPY pyproject.toml uv.lock /app/
RUN uv sync --no-dev --no-install-project

COPY app /app/app

CMD ["uv", "run", "celery", "-A", "app.celery_app:celery", "worker", "-l", "info"]