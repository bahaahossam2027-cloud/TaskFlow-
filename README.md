
# TaskFlow

TaskFlow is a simple task management web application
built with Laravel 12, Blade, Tailwind CSS, and MySQL.

The project provides a reproducible Docker environment,
automated CI checks, and simplified management commands.

## Features

- Create new tasks.
- View and manage existing tasks.
- Edit task information.
- Mark tasks as completed.
- Delete tasks.
- Store tasks in a persistent MySQL database.
- Automated Docker builds and health checks.

## Tech Stack

| Technology | Purpose |
|---|---|
| Laravel 12 | Backend framework |
| PHP 8.3 | Application runtime |
| Blade | Template engine |
| Tailwind CSS 4 | User interface styling |
| Vite | Frontend asset compilation |
| Node.js 22 | Frontend build environment |
| MySQL 8.4 | Database |
| Docker | Containerization |
| Docker Compose | Multi-container management |
| GitHub Actions | Continuous integration |
| GNU Make | Simplified Docker commands |

## Project Structure

```text
TaskFlow/
├── .github/workflows/ci.yml
├── app/
├── bootstrap/
├── config/
├── database/
├── public/
├── resources/
├── routes/
├── tests/
├── docs/
│   ├── screenshots/
│   └── notes.md
├── .dockerignore
├── .env.docker.example
├── .gitignore
├── Dockerfile
├── docker-compose.yml
├── Makefile
├── composer.json
├── composer.lock
├── package.json
├── package-lock.json
├── LICENSE
└── README.md
```

## Prerequisites

- Git
- Docker Engine
- Docker Compose plugin
- GNU Make (optional)
- OpenSSL for application key generation

Windows users can use Docker Desktop or Docker Engine
installed inside WSL 2.

PHP, Composer, Node.js, and MySQL do not need to be
installed locally when running the Dockerized application.

## Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/bahaahossam2027-cloud/TaskFlow-.git
cd TaskFlow-
```

### 2. Prepare the environment

```bash
cp .env.docker.example .env.docker
```

Generate an application key:

```bash
openssl rand -base64 32
```

Open `.env.docker` and set `APP_KEY` to `base64:`
followed by the generated value.

Set `DB_PASSWORD` and `MYSQL_ROOT_PASSWORD` to your
preferred local development passwords.

Do not commit `.env.docker` to version control.

### 3. Build the Docker image

```bash
docker compose --env-file .env.docker build
```

### 4. Start the containers

```bash
docker compose --env-file .env.docker up -d --wait
```

### 5. Run database migrations

```bash
docker compose --env-file .env.docker exec app php artisan migrate --force
```

### 6. Open the application

Visit:

http://localhost:8080/tasks

If Docker requires elevated permissions on your Linux
system, prefix the Docker commands with sudo.

## Quick Start with Makefile

```bash
make setup
make build
make run
make status
make health
```

For systems that require elevated Docker permissions:

```bash
make setup
sudo make run
sudo make status
sudo make health
```

The run command builds the application, starts the
containers, and executes database migrations.

## Docker Architecture

The application consists of two services:

- app: Laravel application running on PHP 8.3.
- db: MySQL 8.4 database server.

The services communicate through a dedicated Docker
network. Database records are stored in a persistent
Docker volume.

The Dockerfile uses multiple stages:

1. Frontend asset compilation.
2. Shared PHP environment preparation.
3. PHP dependency installation.
4. Application runtime.

Development dependencies and frontend build tools are
excluded from the final application image.

## Configuration

| Variable | Description |
|---|---|
| APP_NAME | Application name |
| APP_KEY | Laravel encryption key |
| APP_URL | Application URL |
| DB_HOST | Database service name (db) |
| DB_PORT | Internal MySQL port (3306) |
| DB_DATABASE | Database name |
| DB_USERNAME | Database username |
| DB_PASSWORD | Database password |
| MYSQL_ROOT_PASSWORD | MySQL root password |

The application is available on port 8080.

The database is accessible internally through the
Docker network and is not exposed to the host.

## Health Checks

Application health endpoint:

http://localhost:8080/up

Check container status:

```bash
docker compose --env-file .env.docker ps
```

Check the HTTP health endpoint:

```bash
curl --fail http://localhost:8080/up
```

Both application and database containers include
Docker health checks.

## Testing the Application

1. Open http://localhost:8080/tasks.
2. Create a new task.
3. Edit the task.
4. Mark the task as completed.
5. Refresh the page to verify persistence.
6. Delete the task.

Check the database migrations:

```bash
docker compose --env-file .env.docker exec app php artisan migrate:status
```

## Continuous Integration

GitHub Actions automatically performs the following:

- Validates the Docker Compose configuration.
- Builds the Docker image.
- Starts the application and database containers.
- Runs database migrations.
- Tests the application health endpoint.
- Tests the application homepage.
- Reports container status.
- Cleans up the temporary CI environment.

The workflow runs on pushes to main and feature branches,
and on pull requests targeting main.

## Stop and Cleanup

Stop the application while preserving database data:

```bash
docker compose --env-file .env.docker down
```

Alternatively:

```bash
make stop
```

To remove containers and permanently delete database data:

```bash
docker compose --env-file .env.docker down -v
```

Warning: Removing volumes permanently deletes the
stored database records.

## Screenshots

### Docker Build

![Docker Build](docs/screenshots/01-docker-build.png)

### Running Containers

![Running Containers](docs/screenshots/02-running-containers.png)

### Application

![Application](docs/screenshots/03-application-working.png)

### Database Migrations

![Database Migrations](docs/screenshots/04-database-migrations.png)

### Health Check

![Health Check](docs/screenshots/05-healthcheck.png)

### GitHub Actions

![GitHub Actions](docs/screenshots/06-github-actions.png)

### Makefile

![Makefile](docs/screenshots/07-makefile.png)

## Technical Notes

See [Technical Notes](docs/notes.md) for the problems
encountered during Docker implementation and the
lessons learned.

## Attribution

This project is based on the open-source To-Do List App
developed by fahrilhadi.

Original repository:
https://github.com/fahrilhadi/todolist-app

The original application was extended for an academic
Docker and Git/GitHub assignment, including containerization,
Docker Compose, multi-stage builds, health checks,
continuous integration, documentation, and Makefile commands.

The original author retains credit for the base application.

## License

This project retains the original MIT license.

See the LICENSE file for details.
