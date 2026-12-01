#!/usr/bin/env bash
# Cria o .env a partir do .env.example, gerando senhas e chaves aleatórias.
# Uso: ./scripts/setup.sh [IP_OU_DOMINIO]
set -euo pipefail
cd "$(dirname "$0")/.."

if [[ -f .env ]]; then
  echo "Já existe um .env — nada foi alterado. Apague-o se quiser gerar de novo."
  exit 0
fi

gerar() { LC_ALL=C tr -dc 'A-Za-z0-9' </dev/urandom | head -c "$1"; }

HOST="${1:-localhost}"
PORTA_PENPOT=9001

cp .env.example .env
sed -i.bak \
  -e "s|^HOST_PUBLICO=.*|HOST_PUBLICO=${HOST}|" \
  -e "s|^PENPOT_PUBLIC_URI=.*|PENPOT_PUBLIC_URI=http://${HOST}:${PORTA_PENPOT}|" \
  -e "s|^PENPOT_SECRET_KEY=.*|PENPOT_SECRET_KEY=$(gerar 86)|" \
  -e "s|^PENPOT_DB_PASSWORD=.*|PENPOT_DB_PASSWORD=$(gerar 32)|" \
  -e "s|^DESKTOP_PASSWORD=.*|DESKTOP_PASSWORD=$(gerar 16)|" \
  -e "s|^PUID=.*|PUID=$(id -u)|" \
  -e "s|^PGID=.*|PGID=$(id -g)|" \
  .env
rm -f .env.bak

mkdir -p dados compartilhado/arquivos compartilhado/fontes

echo "✔ .env criado para o host: ${HOST}"
echo
echo "Senha dos apps desktop (usuário: designer):"
grep '^DESKTOP_PASSWORD=' .env | cut -d= -f2
echo
echo "Próximo passo:  docker compose up -d"
echo "Depois abra:    http://${HOST}:8080"
