#!/bin/sh
set -eu

# Align Grafana HTTP port with Vercel's PORT env var (fallback 3000)
if [ -n "${PORT:-}" ]; then
  export GF_SERVER_HTTP_PORT="${PORT}"
fi

# Default database settings for stateless Neon metadata storage
export GF_DATABASE_TYPE="${GF_DATABASE_TYPE:-postgres}"
export GF_DATABASE_SSL_MODE="${GF_DATABASE_SSL_MODE:-require}"
# Grafana expects postgres:// scheme in GF_DATABASE_URL, while Neon gives postgresql://
if [ -n "${GF_DATABASE_URL:-}" ]; then
  case "$GF_DATABASE_URL" in
    postgresql://*) export GF_DATABASE_URL="postgres://${GF_DATABASE_URL#postgresql://}" ;;
  esac
fi

# Remote cache & sessions stored in PostgreSQL (no Redis required)
export GF_REMOTE_CACHE_TYPE="${GF_REMOTE_CACHE_TYPE:-database}"

exec /run.sh "$@"
