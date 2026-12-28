#!/usr/bin/env bash
# Publica la versión actual de index.html a GitHub Pages (misma URL).
# Uso: bash actualizar.sh "mensaje opcional"
set -e
cd "$(dirname "$0")"
MSG="${1:-Actualización informe $(date +%d-%m-%Y)}"
git add index.html
git -c commit.gpgsign=false commit -m "$MSG" || { echo "Sin cambios que publicar."; exit 0; }
git push origin main
echo "Publicado. La URL de GitHub Pages no cambia."
