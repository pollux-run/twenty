#!/bin/sh
set -eu

has_core=$(psql --dbname="$PG_DATABASE_URL" --no-psqlrc --tuples-only --no-align --set=ON_ERROR_STOP=1 \
    --command="SELECT EXISTS (SELECT 1 FROM information_schema.schemata WHERE schema_name = 'core')")
case "$has_core" in
    f) yarn database:init:prod ;;
    t) ;;
    *) echo "Unexpected Twenty database bootstrap status" >&2; exit 1 ;;
esac
yarn command:prod upgrade
yarn command:prod cron:register:all
