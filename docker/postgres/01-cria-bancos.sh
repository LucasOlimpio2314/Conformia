#!/bin/bash
# Roda só na primeira vez que o volume do Postgres é criado.
# Cria o usuário da aplicação (sem superuser) e os bancos de dev e de teste, como no README.
set -euo pipefail

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname postgres \
  -v app_user="$DB_USER" -v app_pass="$DB_PASS" <<'SQL'
CREATE ROLE :"app_user" LOGIN PASSWORD :'app_pass';
CREATE DATABASE conformia OWNER :"app_user";
CREATE DATABASE conformia_test OWNER :"app_user";
SQL
