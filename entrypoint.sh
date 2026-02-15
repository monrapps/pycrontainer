#!/usr/bin/env bash
set -euo pipefail

# Generate crontab from template, substituting CRON_SCHEDULE
envsubst '${CRON_SCHEDULE}' < /etc/supercronic/crontab.tmpl > /etc/supercronic/crontab

echo "==> Schedule: ${CRON_SCHEDULE}"
echo "==> Timezone: ${TZ:-UTC}"
echo "==> Starting supercronic..."

exec supercronic /etc/supercronic/crontab
