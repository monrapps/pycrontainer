#!/usr/bin/env bash
set -euo pipefail

echo "──────────────────────────────────────────"
echo "[$(date -Iseconds)] run.sh started"
echo "──────────────────────────────────────────"

echo "Node.js: $(node --version)"
echo "Python:  $(python3 --version)"

# ── Your logic goes here ─────────────────────
# node /scripts/my-task.js
# python3 /scripts/my-task.py

echo "[$(date -Iseconds)] heartbeat" >> /data/heartbeat.log

echo "[$(date -Iseconds)] run.sh finished"
