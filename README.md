# EasyAdmin-5-Docker-Demo-Unofficial

Unofficial Docker setup for the original [EasyAdmin 5 Demo](https://github.com/EasyCorp/easyadmin-demo) by EasyCorp. Explore and evaluate EasyAdmin locally without installing PHP or Composer. All credit goes to the original developers.

<video src="doc/video/Easy-Admin-Demo.mp4" controls preload="metadata"></video>

[Watch the demo video](doc/video/Easy-Admin-Demo.mp4)

> **About this repository**
>
> This is the upstream EasyAdmin demo, unchanged, with one addition: **I only dockerized it.**
> The application itself (controllers, entities, templates, translations, configuration,
> fixtures and `composer.lock`) comes from EasyCorp. The project-specific files are only
> the Docker setup (`Dockerfile`, `compose.yaml`, `docker/demo.env`), `.gitignore` and
> the documentation. I did not develop the demo application.

## Why use this?

The upstream demo expects a local PHP 8.4 toolchain, Composer and a configured database.
This repository wraps the same demo in a Docker image so that you can explore EasyAdmin 5
in minutes, using only Docker. All dependencies are installed inside the image during
the first build.

## What is included

- Symfony 8.1 and EasyAdmin 5 with PHP 8.4 and Composer inside the image
- SQLite database with preloaded demo data (products, customers, orders, and more)
- CRUD interfaces, role-based demo users and EasyAdmin's built-in feature tour
- A named Docker volume for the database, so your changes survive restarts
- Port binding to `127.0.0.1` only, for local use

## Requirements

- Docker with the Docker Compose plugin
- Internet access for the initial image build (Composer and importmap downloads)

## Quick start

```bash
git clone https://github.com/oTreck/EasyAdmin-5-Docker-Demo-Unofficial.git
cd EasyAdmin-5-Docker-Demo-Unofficial
docker compose up --build -d
```

Open [http://localhost:8000](http://localhost:8000) in your browser. You are automatically
logged in as the administrator, so you can explore all features immediately. After logging
out, you can switch to another demo user on the login screen — no password is required:

| Demo user | Role | Access |
| --- | --- | --- |
| Elena Navarro (admin) | `ROLE_ADMIN` | Full access, including user switching |
| Thomas Weber (editor) | `ROLE_EDITOR` | Can edit, cannot manage users |
| Colette Moreau (reader) | `ROLE_USER` | Read-only view |

The first build can take a few minutes while Docker downloads and installs dependencies.

## Change the port

The demo is reachable only from your own machine. To use another host port:

```bash
APP_PORT=8081 docker compose up --build -d
```

Then open [http://localhost:8081](http://localhost:8081). You can also put
`APP_PORT=8081` in a local `.env` file; the container itself is configured from
`docker/demo.env`.

## Useful commands

| Action | Command |
| --- | --- |
| Start / rebuild | `docker compose up --build -d` |
| Stop (keeps your data) | `docker compose down` |
| Show logs | `docker compose logs -f app` |
| Reset to the original demo data | `docker compose down -v` then `docker compose up -d` |

**Warning:** `docker compose down -v` deletes the `app-data` volume and all changes made
in the demo. On the next start the bundled SQLite database is copied into a fresh volume.
Images uploaded at runtime live inside the container and are lost when the image is rebuilt.

## Docker implementation notes

The containerization details (image, environment, volume and build steps) are documented
in [README-Docker.md](README-Docker.md).

## Working on the application

The original development workflow still works if you have PHP 8.4 and Composer installed:

```bash
make install   # PHP and importmap dependencies
symfony serve  # start the local Symfony server
make check     # lint and tests
make fixtures  # reset the demo database
```

## Local use only

This is a learning and evaluation demo. It runs in Symfony's `dev` environment with
debug mode enabled, a fixed local secret and one-click login. Do not expose it to the
public internet or use it as a production application.

## Troubleshooting

- **Build fails:** the image build needs internet access for Composer and importmap.
- **Port already in use:** set `APP_PORT` to a free port as shown above.
- **Old or broken demo data:** reset with `docker compose down -v` and start again.

## Credits and license

This is an unofficial Docker adaptation of the
[EasyAdmin Demo Application](https://github.com/EasyCorp/easyadmin-demo) by EasyCorp.
All credit for EasyAdmin and the original demo goes to EasyCorp and its contributors;
this repository only makes the original demo easier to run locally.

The application is distributed under the MIT License. See [LICENSE.md](LICENSE.md).
For more information, visit the [EasyAdmin documentation](https://symfony.com/bundles/EasyAdminBundle/current/index.html).
