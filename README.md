# EasyAdmin 5 Docker Demo

Want to try EasyAdmin 5 locally without setting up PHP, Composer, Symfony or a database on your machine?

This project provides a ready-to-run Docker version of the official [EasyAdmin Demo](https://github.com/EasyCorp/easyadmin-demo). It is designed for developers who want to explore EasyAdmin, test its features and get familiar with its admin interface in minutes.

All you need is Docker.

## Requirements

- Docker with Docker Compose
- Internet access for the initial build

## Quick Start

Clone or download this repository, open a terminal in the project directory and run:

```bash
docker compose up --build -d
```

Open [http://localhost:8000](http://localhost:8000) in your browser.

You will be automatically logged in as an administrator and can start exploring the demo immediately. The first build may take a few minutes while Docker downloads and installs the dependencies.

## What's Included

- EasyAdmin 5 and Symfony
- PHP 8.4 and Composer inside the Docker image
- SQLite database with preloaded demo data
- CRUD interfaces for products, customers, orders and more
- Demo users with different permission levels
- Built-in feature tour with source code examples
- Persistent database storage using a Docker volume

No additional local PHP installation or database server is required.

## Stop the Demo

```bash
docker compose down
```

Your database changes are preserved.

## Reset the Demo

To restore the initial demo database:

```bash
docker compose down -v
docker compose up -d
```

**Warning:** This removes the database volume and all changes stored in it.

## Local Development Only

This demo is intended for local testing, evaluation and learning. It runs in Symfony's development environment with automatic administrator login and is not suitable for production or public deployment.

## Credits and License

This is an unofficial Docker adaptation of the original [EasyAdmin Demo Application](https://github.com/EasyCorp/easyadmin-demo) by EasyCorp.

All credit for EasyAdmin and the original demo application goes to EasyCorp and its contributors. This project simply makes the demo easier to run locally with Docker.

The project is distributed under the MIT License. See [LICENSE.md](LICENSE.md) for details.

For more information, visit the [EasyAdmin documentation](https://symfony.com/bundles/EasyAdminBundle/current/index.html).# EasyAdmin-5-Docker-Demo
