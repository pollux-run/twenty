#!/bin/sh
set -eu

export PG_DATABASE_URL="${DATABASE_URL:?Pollux database is required}"
export SERVER_URL="${POLLUX_URL:?Pollux environment URL is required}"
export REDIS_URL="${CACHE_URL:?Enable the Pollux managed cache}"
: "${ENCRYPTION_KEY:?Configure the environment's encryption key}"
: "${APP_SECRET:?Configure the environment's application secret}"
export NODE_PORT="${PORT:-3000}"
export STORAGE_TYPE=S_3
export STORAGE_S3_ENDPOINT="${STORAGE_ENDPOINT:?Pollux storage is required}"
export STORAGE_S3_NAME="${STORAGE_NAME:?Pollux storage bucket is required}"
export STORAGE_S3_REGION="${STORAGE_REGION:?Pollux storage region is required}"
export STORAGE_S3_ACCESS_KEY_ID="${STORAGE_ACCESS_KEY_ID:?Pollux storage credentials are required}"
export STORAGE_S3_SECRET_ACCESS_KEY="${STORAGE_SECRET_ACCESS_KEY:?Pollux storage credentials are required}"
export STORAGE_S3_PRESIGNED_URL_ENABLED=false
export DISABLE_DB_MIGRATIONS=true
export DISABLE_CRON_JOBS_REGISTRATION=true

exec "$@"
