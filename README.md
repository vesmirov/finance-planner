<h1 align="center">finance-planner</h1>

<p align="center">
  Monthly budget planner. Go API, React web app, SQLite.
</p>

<p align="center">
  <a href="https://github.com/vesmirov/finance-planner/tags"><img src="https://img.shields.io/github/v/tag/vesmirov/finance-planner?label=release&color=3B82F6" alt="Latest release"></a>
  <a href="https://github.com/vesmirov/finance-planner/actions/workflows/ci.yml"><img src="https://github.com/vesmirov/finance-planner/actions/workflows/ci.yml/badge.svg?branch=master" alt="CI"></a>
</p>

<p align="center">
  <img src="docs/screenshots.png" width="900" alt="Plan screen on desktop and on a phone">
</p>

## Features

- Income sources, expense categories, savings categories.
- Monthly and annual items; annual ones count as 1/12 per month.
- Per-item currency, converted to one target currency; rates refresh
  automatically.
- Totals and shares of income: expenses, savings, buffer.
- Multiple users, each with a separate plan; an admin manages accounts.
- Two containers, one SQLite file; `amd64` and `arm64` images.

## Layout

- `api/` — Go, SQLite
- `web/` — React, TypeScript, Vite; nginx serves it and proxies `/api`
- `deploy/` — example compose file for the published images

## Development

```sh
make dev     # api via go run, database api/finance.db
make web     # Vite dev server
make test
make lint
make up      # web + api in containers, http://127.0.0.1:8090
```

```sh
cd api
go run ./cmd/finance admin create -login <name>
go run ./cmd/finance admin password -login <name>
```

Flags and environment: `-db <path>` / `FINANCE_DB` (default `./finance.db`),
`FINANCE_RATES_REFRESH` (default `5m`, `0` = off).

## Run with Docker Compose

Images `ghcr.io/vesmirov/finance-planner-api` and
`ghcr.io/vesmirov/finance-planner-web` are built on `v*` tags.

```sh
cd deploy
cp .env.example .env
mkdir data && sudo chown 1000:1000 data
docker compose up -d
docker compose exec api finance admin create -login <name>
```

The web container listens on `127.0.0.1:8090` (`FINANCE_PORT`). Serve it
through an HTTPS reverse proxy that sends `X-Forwarded-Proto`.

Backup: `sqlite3 finance.db "VACUUM INTO 'backup.db'"`. Restore: stop, replace
`finance.db` (no `-wal`/`-shm` files next to it), start.
