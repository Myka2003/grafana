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

# Streamlined personal UI: land directly on the Douban dashboard, Chinese UI, hide unused enterprise/ops menus
export GF_USERS_DEFAULT_LANGUAGE="${GF_USERS_DEFAULT_LANGUAGE:-zh-Hans}"
export GF_USERS_HOME_PAGE="${GF_USERS_HOME_PAGE:-/d/douban-film-2026/douban-film-2026}"
export GF_DASHBOARDS_DEFAULT_HOME_DASHBOARD_PATH="${GF_DASHBOARDS_DEFAULT_HOME_DASHBOARD_PATH:-/var/lib/grafana/dashboards/douban-film-2026.json}"
export GF_NEWS_NEWS_FEED_ENABLED="${GF_NEWS_NEWS_FEED_ENABLED:-false}"
export GF_HELP_ENABLED="${GF_HELP_ENABLED:-false}"
export GF_UNIFIED_ALERTING_ENABLED="${GF_UNIFIED_ALERTING_ENABLED:-false}"
export GF_EXPLORE_ENABLED="${GF_EXPLORE_ENABLED:-false}"

exec /run.sh "$@"
