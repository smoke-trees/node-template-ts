#!/usr/bin/env bash
# Runs sql/query.sql. Defaults match src/settings.ts; override with PG* env vars.
set -euo pipefail
BASEDIR=$(dirname "$0")

export PGHOST="${PGHOST:-localhost}"
export PGDATABASE="${PGDATABASE:-postgres}"
export PGUSER="${PGUSER:-postgres}"
export PGPORT="${PGPORT:-5432}"
export PGPASSWORD="${PGPASSWORD:-mysecretpassword}"

psql -v ON_ERROR_STOP=1 -f "$BASEDIR/query.sql"
