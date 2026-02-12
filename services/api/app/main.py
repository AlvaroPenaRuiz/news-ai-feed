from fastapi import FastAPI

app = FastAPI(title="news-ai-feed API")

@app.get("/health")
def health():
    return {"status": "ok"}