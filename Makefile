.PHONY: dev up down dbshell seed lint test
dev: ; docker compose -f infra/docker/compose.dev.yml up --build
up: ; docker compose -f infra/docker/compose.dev.yml up -d
down: ; docker compose -f infra/docker/compose.dev.yml down -v
dbshell: ; docker exec -it pg psql -U postgres app
seed: ; poetry run python -m packages.ingestion.cli seed
