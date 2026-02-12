import os
from celery import Celery

REDIS_URL = os.getenv("REDIS_URL", "redis://redis:6379/0")

celery = Celery(
    "news_ai_feed",
    broker=REDIS_URL,
    backend=REDIS_URL,
)

@celery.task(name="ping")
def ping():
    return "pong"