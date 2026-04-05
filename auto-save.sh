#!/bin/bash
# Auto-salva e envia para o GitHub quando um arquivo é modificado

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$REPO_DIR"

echo "Monitorando alterações em: $REPO_DIR"
echo "Pressione Ctrl+C para parar."
echo ""

while true; do
  inotifywait -r -e modify,create,delete,move \
    --exclude '\.git' \
    "$REPO_DIR" 2>/dev/null

  sleep 2  # aguarda um pouco para acumular mudanças rápidas

  CHANGES=$(git status --porcelain)
  if [ -n "$CHANGES" ]; then
    TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
    git add .
    git commit -m "Auto-save: $TIMESTAMP"
    git push origin main
    echo "[$TIMESTAMP] Salvo e enviado para o GitHub."
  fi
done
