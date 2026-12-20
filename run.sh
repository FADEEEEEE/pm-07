#!/usr/bin/env bash
set -Eeuo pipefail
umask 077
WORK="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "$WORK/config.env"
mkdir -p "$WORK/out" "$WORK/backups" "$WORK/logs"
LOG="$WORK/logs/run.log"
STAMP="$(date +%Y%m%d_%H%M%S)"
log() { printf '%s [%s] %s\n' "$(date -Is)" "$1" "$2" >> "$LOG"; }
trap 'rc=$?; log ERROR "exit=$rc"; exit "$rc"' ERR
db_query() { "$CLIENT" --defaults-file="$AUTH" --batch --raw --skip-column-names --database="$DB" --execute="$1"; }
dump_db() { "$DUMP" --defaults-file="$AUTH" --single-transaction --no-tablespaces --set-gtid-purged=OFF --default-character-set=utf8mb4 --result-file="$1" "$DB"; }
run_task() {
    local file="$WORK/backups/${DB}_${STAMP}.sql"
    dump_db "$file"
    test -s "$file"
    sha256sum "$file" > "$file.sha256"
    sha256sum --check "$file.sha256"
    find "$WORK/backups" -maxdepth 1 -type f -name "${DB}_*.sql" -mtime +6 -print -delete >> "$LOG"
    find "$WORK/backups" -maxdepth 1 -type f -name "${DB}_*.sql.sha256" -mtime +6 -print -delete >> "$LOG"
    log INFO "backup=$file"
}
log INFO "START db=$DB"
run_task
log INFO "END result=OK"
exit 0
