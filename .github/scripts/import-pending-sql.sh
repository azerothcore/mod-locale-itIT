#!/usr/bin/env bash
# Moves every data/sql/db_world/pending/*.sql to data/sql/db_world/updates/ItLocale_YYYY_MM_DD_NN.sql
#
# NN is a zero-padded counter of the imports done on the same day, starting from 00.
# The files are moved as they are, without adding a header: the content (and so the hash) stays the same,
# which lets the core DB updater recognise the rename instead of applying the file a second time.
#
# The "ItLocale_" prefix keeps the names unique among the core and all the modules: the updater stops
# if two SQL files share the same name.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
PENDING_DIR="$ROOT/data/sql/db_world/pending"
UPDATES_DIR="$ROOT/data/sql/db_world/updates"
PREFIX="ItLocale"
TODAY="$(date +%Y_%m_%d)"

mkdir -p "$UPDATES_DIR"

# Highest NN already used today (empty if none)
last="$(find "$UPDATES_DIR" -maxdepth 1 -name "${PREFIX}_${TODAY}_[0-9][0-9].sql" | sort | tail -n 1)"
if [[ -n "$last" ]]; then
    n=$((10#$(basename "$last" .sql | grep -oE '[0-9]+$') + 1))
else
    n=0
fi

# pending files are named rev_<timestamp>.sql: sorting by name keeps the order they were created in
while IFS= read -r entry; do
    [[ -f "$entry" ]] || continue
    out="$UPDATES_DIR/${PREFIX}_${TODAY}_$(printf '%02d' "$n").sql"
    mv "$entry" "$out"
    echo "$(basename "$entry") -> $(basename "$out")"
    n=$((n + 1))
done < <(find "$PENDING_DIR" -maxdepth 1 -name '*.sql' | sort)

echo "Done."
