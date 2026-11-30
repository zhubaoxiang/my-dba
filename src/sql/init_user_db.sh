#!/bin/bash
set -e

# 口令必须由部署环境注入，禁止写死在脚本里
: "${SCAN_ROLE_PASSWORD:?请先设置 SCAN_ROLE_PASSWORD 环境变量}"
SCAN_DB="${SCAN_DB:-scancenterdb}"

psql -v ON_ERROR_STOP=1 \
  --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" \
  -v role_password="$SCAN_ROLE_PASSWORD" \
  -v scan_db="$SCAN_DB" <<'EOSQL'
CREATE ROLE scancenter LOGIN PASSWORD :'role_password';
GRANT ALL PRIVILEGES ON DATABASE :"scan_db" TO scancenter;
EOSQL
