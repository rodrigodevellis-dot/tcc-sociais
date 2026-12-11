#!/usr/bin/env zsh
set -euo pipefail

REPO="$HOME/tcc-sociais"
ORIGEM="$HOME/Downloads/textos-tcc/documentacao-tcc.html"
GERADOR="$HOME/Downloads/textos-tcc/publicar_tcc_sociais.py"
MSG="${1:-Atualizar pesquisa e documentacao}"

git -C "$REPO" pull --ff-only

if [[ -f "$ORIGEM" && -f "$GERADOR" ]]; then
  python3 "$GERADOR" \
    --entrada "$ORIGEM" \
    --raiz-publicacao "$REPO" \
    --subpasta leituras
fi

if [[ -z "$(git -C "$REPO" status --porcelain)" ]]; then
  echo "Nenhuma alteração para publicar."
  exit 0
fi

git -C "$REPO" add -A
git -C "$REPO" commit -m "$MSG"
git -C "$REPO" push origin main
echo "Enviado. O GitHub Pages costuma atualizar em 1 a 3 minutos."
