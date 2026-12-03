
.DEFAULT_GOAL := help
.RECIPEPREFIX := >

DOCKER ?= docker
COMPOSE = $(DOCKER) compose --env-file .env.docker

.PHONY: help setup build run stop restart logs status migrate health clean

help:
> @echo "TaskFlow - Docker Management Commands"
> @echo "-------------------------------------"
> @echo "make setup   - Prepare Docker environment"
> @echo "make build   - Build Docker image"
> @echo "make run     - Start application and database"
> @echo "make stop    - Stop containers"
> @echo "make restart - Restart containers"
> @echo "make logs    - Show container logs"
> @echo "make status  - Show container status"
> @echo "make migrate - Run database migrations"
> @echo "make health  - Check application health"
> @echo "make clean   - Remove containers and database volume"

setup:
> @if [ ! -f .env.docker ]; then \
    cp .env.docker.example .env.docker; \
    key="base64:$$(openssl rand -base64 32)"; \
    sed -i "s|^APP_KEY=.*|APP_KEY=$$key|" .env.docker; \
    echo "Docker environment created successfully."; \
  else \
    echo "Docker environment already exists."; \
  fi

build:
> $(COMPOSE) build

run:
> $(COMPOSE) up -d --build --wait
> $(COMPOSE) exec -T app php artisan migrate --force
> @echo "TaskFlow is running at http://localhost:8080"

stop:
> $(COMPOSE) down

restart:
> $(COMPOSE) restart

logs:
> $(COMPOSE) logs -f

status:
> $(COMPOSE) ps

migrate:
> $(COMPOSE) exec -T app php artisan migrate --force

health:
> curl --fail --silent --output /dev/null http://127.0.0.1:8080/up
> @echo "TaskFlow is healthy."

clean:
> $(COMPOSE) down -v --remove-orphans
