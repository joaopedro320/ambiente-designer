#!/usr/bin/env bash
# Faz backup do Penpot (banco + arquivos) e das pastas locais.
# Uso: ./scripts/backup.sh            -> salva em ./backups/AAAA-MM-DD_HHMM/
set -euo pipefail
cd "$(dirname "$0")/.."

DESTINO="backups/$(date +%Y-%m-%d_%H%M)"
mkdir -p "$DESTINO"

echo "→ Banco de dados do Penpot..."
docker compose exec -T penpot-postgres pg_dump -U penpot -Fc penpot > "$DESTINO/penpot.dump"

echo "→ Arquivos (imagens, fontes) do Penpot..."
docker compose run --rm --no-deps -T --entrypoint tar penpot-backend \
  czf - -C /opt/data/assets . > "$DESTINO/penpot-assets.tar.gz"

echo "→ Pasta compartilhada e configurações dos apps desktop..."
tar czf "$DESTINO/compartilhado.tar.gz" compartilhado
[[ -d dados ]] && tar czf "$DESTINO/dados.tar.gz" dados || true
cp .env "$DESTINO/env.backup"

echo "✔ Backup salvo em $DESTINO"
echo "  Guarde também uma cópia fora desta máquina."
