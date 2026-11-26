# AGENTS.md

## Project

Official EasyAdmin 5 demo app: Symfony 8.1, PHP 8.4, Doctrine ORM with SQLite.
It is a plant-shop backend showcasing EasyAdmin features; demo data is restored
from Foundry stories/fixtures. It is a demo, not a production application.

## Layout

- `src/` — PSR-4 `App\` namespace (CRUD controllers in `src/Admin/`, entities, factories, stories, security).
- `templates/`, `translations/`, `config/` — Twig templates, translations, YAML config.
- `tests/` — PHPUnit tests (`App\Tests\`), bootstrap in `tests/bootstrap.php`.
- `var/data.db` — SQLite database; `public/uploads/` — uploaded demo images.
- `docker/demo.env` — environment used inside the container; a local `.env` is not required for Docker.

## Setup and running

- `make install` (or `composer install`) installs PHP and importmap dependencies.
- Local server: `symfony serve`, or `php -S localhost:8000 -t public/` without the Symfony CLI.
- Docker: `docker compose up --build -d`, then open http://localhost:8000.
  Port is bound to 127.0.0.1; override with `APP_PORT=8081`.
- Logs: `docker compose logs -f app`.
- `docker compose down -v` deletes the `app-data` volume and all demo data changes.

## Verification (run after changes)

- `make test` — PHPUnit (pass options via `args="--filter=..."`).
- `make lint` — php-cs-fixer dry run, Twig/YAML/container/translations lint, Doctrine schema validation.
- `make check` — lint plus tests; this is the pre-commit gate.
- `make cs-fix` — apply PHP code-style fixes.

## Conventions

- Keep changes minimal and follow the existing Symfony/EasyAdmin patterns in neighboring files.
- Respect `composer.lock`; regenerate it only when dependencies are intentionally changed.
- Do not edit `vendor/`, `var/`, or generated assets.
- To reset demo data locally: `make fixtures` (deletes `var/data.db` and reloads Foundry stories).
- Bug fixes are welcome; discuss new features in an issue before implementing them (see README.md).

## Environment notes

- Building the Docker image requires internet access for Composer and importmap.
- A working Docker daemon/socket is required for `docker compose`; if unavailable, report it
  instead of trying to start a daemon without the necessary privileges.
