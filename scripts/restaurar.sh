#!/usr/bin/env bash
# Restaura um backup feito com ./scripts/backup.sh
# Uso: ./scripts/restaurar.sh backups/AAAA-MM-DD_HHMM
# ATENÇÃO: substitui os projetos atuais do Penpot pelos do backup.
set -euo pipefail
cd "$(dirname "$0")/.."

ORIGEM="${1:?Informe a pasta do backup, ex.: backups/2026-12-01_1030}"
[[ -f "$ORIGEM/penpot.dump" ]] || { echo "penpot.dump não encontrado em $ORIGEM"; exit 1; }

read -r -p "Isso vai SUBSTITUIR os dados atuais do Penpot. Continuar? [s/N] " ok
[[ "$ok" =~ ^[sS]$ ]] || exit 1

docker compose up -d --wait penpot-postgres

echo "→ Restaurando banco..."
docker compose stop penpot-backend penpot-frontend penpot-exporter penpot-admin-console || true
docker compose exec -T penpot-postgres psql -U penpot -d postgres -q \
  -c 'DROP DATABASE IF EXISTS penpot WITH (FORCE);' -c 'CREATE DATABASE penpot;'
docker compose exec -T penpot-postgres pg_restore -U penpot -d penpot --no-owner < "$ORIGEM/penpot.dump"

echo "→ Restaurando arquivos do Penpot..."
docker compose run --rm --no-deps -T --entrypoint sh penpot-backend \
  -c 'rm -rf /opt/data/assets/* && tar xzf - -C /opt/data/assets' < "$ORIGEM/penpot-assets.tar.gz"

[[ -f "$ORIGEM/compartilhado.tar.gz" ]] && tar xzf "$ORIGEM/compartilhado.tar.gz"
[[ -f "$ORIGEM/dados.tar.gz" ]] && tar xzf "$ORIGEM/dados.tar.gz"

docker compose up -d
echo "✔ Restauração concluída."
