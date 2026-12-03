
# Technical Notes

## 1. Biggest Docker Problem

The main problem encountered during Docker implementation
was a PHP version mismatch between the dependency installation
stage and the application runtime.

The Composer base image used PHP 8.5, while the locked
nette/schema dependency supported PHP versions from 8.1
through 8.4.

This caused the Docker build to fail during composer install.

### Solution

I created a shared PHP 8.3 base stage and copied the Composer
executable into the dependency installation stage.

Both dependency installation and the application runtime
now use the same PHP version.

This resolved the compatibility problem without changing
the existing Composer dependency lock file.

## 2. Additional Docker Problem

After building the Docker image successfully, the Laravel
container stopped during startup.

The container logs reported:

Class "Laravel\Pail\PailServiceProvider" not found.

The application was using generated Laravel cache files
from the local development environment, while development
dependencies were excluded from the Docker image.

### Solution

I excluded generated bootstrap cache files using
.dockerignore and regenerated Laravel package discovery
inside the Docker image.

After rebuilding the image, the application started
successfully and connected to the MySQL container.

## 3. Local Database Compatibility

During local development, the database migrations failed
because the database engine restricted index length.

I resolved the issue by setting the default Laravel
string length to 191 characters.

All four database migrations then completed successfully.

## 4. Git and GitHub Lesson

The most important lesson was the value of separating
development work into meaningful commits and feature branches.

Instead of placing all Docker changes directly on the main
branch, I created a feature/docker-setup branch.

The Dockerfile, Compose configuration, compatibility fixes,
CI workflow, automation commands, and documentation were
organized into separate commits.

I also learned how to manage Git remotes, resolve
authentication issues, and protect sensitive environment
files from being committed.

## 5. Verification

The project was verified through:

- Successful Docker image builds.
- Running Laravel and MySQL containers.
- Successful database migrations.
- Application and database health checks.
- Manual application testing.
- Successful GitHub Actions integration checks.
- Successful Makefile execution.

## Conclusion

This assignment demonstrated how Docker and Git/GitHub
can improve application portability, reproducibility,
maintainability, and development workflows.
