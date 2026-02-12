ENV_FILE=infra/.env

COMPOSE_DEV=docker compose --env-file $(ENV_FILE) -f infra/docker-compose.yml
COMPOSE_PROD=docker compose --env-file $(ENV_FILE) -f infra/docker-compose.yml -f infra/docker-compose.prod.yml

up:
	$(COMPOSE_DEV) up -d --build

down:
	$(COMPOSE_DEV) down

ps:
	$(COMPOSE_DEV) ps

logs-api:
	$(COMPOSE_DEV) logs -f api

logs-worker:
	$(COMPOSE_DEV) logs -f worker

logs-beat:
	$(COMPOSE_DEV) logs -f beat

reset:
	$(COMPOSE_DEV) down -v

up-prod:
	$(COMPOSE_PROD) up -d --build

down-prod:
	$(COMPOSE_PROD) down

ps-prod:
	$(COMPOSE_PROD) ps