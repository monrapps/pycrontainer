FROM nikolaik/python-nodejs:python3.12-nodejs22-slim

# ── Supercronic (cron for containers) ────────────────────────────
ARG SUPERCRONIC_VERSION=v0.2.43
ARG TARGETARCH

RUN apt-get update && apt-get install -y --no-install-recommends \
        curl ca-certificates tini gettext-base \
    && ARCH=$(case "${TARGETARCH}" in \
         arm64) echo "arm64" ;; \
         *)     echo "amd64" ;; \
       esac) \
    && curl -fsSL "https://github.com/aptible/supercronic/releases/download/${SUPERCRONIC_VERSION}/supercronic-linux-${ARCH}" \
         -o /usr/local/bin/supercronic \
    && chmod +x /usr/local/bin/supercronic \
    && apt-get purge -y curl \
    && apt-get autoremove -y \
    && rm -rf /var/lib/apt/lists/*

# ── Directory structure ──────────────────────────────────────────
RUN mkdir -p /scripts /data /etc/supercronic

# ── Copy files ───────────────────────────────────────────────────
COPY crontab.tmpl /etc/supercronic/crontab.tmpl
COPY entrypoint.sh /entrypoint.sh
COPY scripts/ /scripts/

# ── Install Python dependencies ──────────────────────────────────
RUN if [ -f /scripts/requirements.txt ]; then \
        pip install --no-cache-dir -r /scripts/requirements.txt; \
    fi

RUN chmod +x /entrypoint.sh /scripts/run.sh

WORKDIR /scripts

ENTRYPOINT ["tini", "--"]
CMD ["/entrypoint.sh"]
