# crontainer

Container Docker para executar scripts bash periodicamente via cron. Suporta **Node.js 22** e **Python 3.12**.

## Stack

- **Base image**: `nikolaik/python-nodejs` (Debian slim)
- **Cron engine**: [Supercronic](https://github.com/aptible/supercronic) - logs vao para `docker logs`, preserva env vars
- **Init**: tini (signal forwarding + zombie reaping)

## Estrutura

```
crontainer/
├── Dockerfile
├── docker-compose.yml
├── .env                  # configuracao (timezone, schedule)
├── crontab.tmpl          # template do crontab
├── entrypoint.sh         # gera crontab e inicia supercronic
└── scripts/
    ├── run.sh            # script principal (edite aqui)
    └── requirements.txt  # dependencias Python (opcional)
```

## Quick start

```bash
# build e start
docker compose up --build -d

# ver logs
docker compose logs -f runner

# executar manualmente
docker compose exec runner /scripts/run.sh

# parar
docker compose down
```

## Configuracao

Edite o `.env`:

| Variavel        | Default             | Descricao                     |
|-----------------|---------------------|-------------------------------|
| `TZ`            | `America/Sao_Paulo` | Timezone do container         |
| `CRON_SCHEDULE` | `0 4 * * *`         | Expressao cron (padrao: 4h)   |
| `NODE_ENV`      | `production`        | Ambiente Node.js              |

Apos alterar, reinicie o container:

```bash
docker compose up -d
```

## Scripts

Edite `scripts/run.sh` com sua logica. Os scripts sao montados via volume, entao mudancas sao aplicadas no proximo tick do cron sem precisar de rebuild.

Para adicionar dependencias Python, crie `scripts/requirements.txt` e faca rebuild:

```bash
docker compose up --build -d
```

## Exemplos de schedule

| Expressao       | Descricao               |
|-----------------|--------------------------|
| `*/5 * * * *`   | A cada 5 minutos         |
| `*/15 * * * *`  | A cada 15 minutos        |
| `0 * * * *`     | A cada hora              |
| `0 4 * * *`     | Todo dia as 4h           |
| `0 0 * * 1`     | Toda segunda a meia-noite|
