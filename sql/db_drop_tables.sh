#!/usr/bin/env bash
# Usage: sql/db_drop_tables.sh <table> [<table> ...]
# Defaults match src/settings.ts; override with PG* env vars.
set -euo pipefail

if [ "$#" -eq 0 ]; then
	echo "Usage: $0 <table> [<table> ...]" >&2
	exit 1
fi

export PGHOST="${PGHOST:-localhost}"
export PGDATABASE="${PGDATABASE:-postgres}"
export PGUSER="${PGUSER:-postgres}"
export PGPORT="${PGPORT:-5432}"
export PGPASSWORD="${PGPASSWORD:-mysecretpassword}"

for table in "$@"; do
	psql -v ON_ERROR_STOP=1 -c "DROP TABLE IF EXISTS \"$table\";"
done
