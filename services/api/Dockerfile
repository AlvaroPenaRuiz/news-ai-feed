FROM python:3.13-slim

WORKDIR /app

# uv
RUN pip install --no-cache-dir uv

# deps
COPY pyproject.toml uv.lock /app/
RUN uv sync --no-dev --no-install-project

# app
COPY app /app/app

EXPOSE 8000
CMD ["uv", "run", "uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]