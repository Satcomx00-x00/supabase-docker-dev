.PHONY: up down restart logs ps reset

up:
	docker compose up -d

down:
	docker compose down --remove-orphans

restart:
	docker compose down --remove-orphans
	docker compose up -d

logs:
	docker compose logs -f --tail=100

ps:
	docker compose ps

reset:
	docker compose down --remove-orphans -v
	docker compose up -d
