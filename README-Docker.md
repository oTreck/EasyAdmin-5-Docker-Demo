# Docker Implementation Notes

This document describes the containerization that was added on top of the unmodified
upstream demo. For usage instructions, see [README.md](README.md).

## What was changed

Only Docker packaging was added. The Composer lockfile, EasyAdmin controllers, Symfony
configuration, translations, fixtures and demo images come from the upstream project.

- `Dockerfile` — based on `php:8.4-cli`, installs the PHP extensions required by the demo
  (`intl`, `mbstring`, `pdo_sqlite`, `zip`), copies Composer 2 from the official image,
  installs the versions pinned in `composer.lock`, then copies `docker/demo.env` to
  `/app/.env`, clears the cache, installs assets and importmap dependencies, and finally
  drops privileges to `www-data`. The built-in PHP web server serves the app on port 8000.
- `compose.yaml` — builds the image, binds `127.0.0.1:${APP_PORT:-8000}:8000`, loads
  `docker/demo.env` and mounts the named volume `app-data` at `/app/var`.
- `docker/demo.env` — configuration used inside the container. A local `.env` file is
  neither required nor used by the container.

## Why the dev environment

The demo intentionally runs with `APP_ENV=dev` and `APP_DEBUG=1`. This keeps the
one-click demo login and fixture restoration working. The port is bound to
`127.0.0.1`, so the container is not reachable from other machines.

## Data storage

- The SQLite database is shipped as `var/data.db` in the image. On the first start,
  Docker copies it into the `app-data` volume mounted at `/app/var`.
- `docker compose down` keeps the volume and your changes; `docker compose down -v`
  removes it and restores the original demo data on the next start.
- Files uploaded at runtime under `public/uploads` are not mounted as a volume and are
  lost when the image is rebuilt.

## Port configuration

Set `APP_PORT=8081` in your shell or in a local `.env` file before starting the stack:

```bash
APP_PORT=8081 docker compose up --build -d
```

## Updating an existing installation

Replace the Docker files and documentation with the new versions, then run
`docker compose up --build -d`. The named database volume is preserved.

View logs with:

```bash
docker compose logs -f app
```

Only reset the demo data completely when needed:

```bash
docker compose down -v
docker compose up --build -d
```

## Verification status

The project structure, configuration files and the integrity of the bundled SQLite
database were checked. A full Docker build and browser test were not possible in the
authoring environment. The build requires internet access for Composer and importmap.
