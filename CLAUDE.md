# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

**crontainer** is a Docker-based periodic task runner. It uses Supercronic to execute `scripts/run.sh` on a configurable cron schedule inside a container with Node.js 22 and Python 3.12.

## Commands

```bash
# Build and start
docker compose up --build -d

# View logs
docker compose logs -f runner

# Run script manually (one-off)
docker compose exec runner /scripts/run.sh

# Restart after config changes
docker compose up -d

# Stop
docker compose down
```

## Architecture

- **Dockerfile** — Builds on `nikolaik/python-nodejs:python3.12-nodejs22-slim`, installs Supercronic (cron engine) and tini (init). Installs `scripts/requirements.txt` if present.
- **entrypoint.sh** — Uses `envsubst` to generate the crontab from `crontab.tmpl` (substituting `$CRON_SCHEDULE` env var), then `exec`s Supercronic.
- **docker-compose.yml** — Mounts `./scripts` as read-only and `./data` as read-write. Config via `.env` file (`TZ`, `CRON_SCHEDULE`, `NODE_ENV`).
- **scripts/run.sh** — The user-editable entry point executed each cron tick. Mounted via volume, so changes don't require rebuild.
- **scripts/requirements.txt** — Python dependencies. Requires `docker compose up --build` to install.

## Key Design Decisions

- Scripts are volume-mounted (no rebuild needed for logic changes), but `requirements.txt` is installed at build time (rebuild required for new dependencies).
- Supercronic (not traditional cron) because it preserves env vars, outputs to stdout/stderr for `docker logs`, and handles signals correctly.
- Schedule is configurable via `CRON_SCHEDULE` env var, templated at container startup.
