#!/usr/bin/env bash
#
# nuevo-video.sh <slug>
#
# Crea la carpeta de un vídeo nuevo a partir de content/videos/_plantilla/:
# calcula el siguiente número correlativo, copia la plantilla, rellena `id` y
# `slug` en video.json e imprime la ruta creada.
#
#   ./scripts/nuevo-video.sh cuanto-necesitas-para-la-entrada
#
set -euo pipefail

RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VIDEOS="$RAIZ/content/videos"
PLANTILLA="$VIDEOS/_plantilla"

error() { printf 'Error: %s\n' "$1" >&2; exit 1; }

# --- Argumentos ---------------------------------------------------------

if [[ $# -ne 1 ]]; then
  printf 'Uso: %s <slug-en-kebab-case>\n' "$(basename "$0")" >&2
  exit 64
fi

SLUG="$1"

if [[ ! "$SLUG" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]]; then
  error "el slug debe ir en kebab-case: solo minúsculas, números y guiones (recibido: '$SLUG')."
fi

[[ -d "$PLANTILLA" ]] || error "no encuentro la plantilla en $PLANTILLA."

if compgen -G "$VIDEOS/[0-9][0-9][0-9]-$SLUG" > /dev/null; then
  error "ya existe un vídeo con el slug '$SLUG'."
fi

# --- Siguiente número correlativo ---------------------------------------

ULTIMO=0
for dir in "$VIDEOS"/[0-9][0-9][0-9]-*; do
  [[ -d "$dir" ]] || continue
  n="${dir##*/}"
  n="${n%%-*}"
  # 10# fuerza base decimal: si no, 008 y 009 se interpretan como octal.
  if (( 10#$n > ULTIMO )); then ULTIMO=$((10#$n)); fi
done

ID="$(printf '%03d' $((ULTIMO + 1)))"
DESTINO="$VIDEOS/$ID-$SLUG"

[[ ! -e "$DESTINO" ]] || error "$DESTINO ya existe."

# --- Copia y relleno ----------------------------------------------------

cp -R "$PLANTILLA" "$DESTINO"

sed -i \
  -e "s|\"id\": \"000\"|\"id\": \"$ID\"|" \
  -e "s|\"slug\": \"\"|\"slug\": \"$SLUG\"|" \
  -e "s|\"assets_dir\": \"~/moore-beyond/media/000\"|\"assets_dir\": \"~/moore-beyond/media/$ID\"|" \
  "$DESTINO/video.json"

sed -i \
  -e "s|\"video_id\": \"000\"|\"video_id\": \"$ID\"|" \
  -e "s|\"id\": \"000_|\"id\": \"${ID}_|" \
  "$DESTINO/overlays.json"

# --- Comprobación -------------------------------------------------------

if command -v node > /dev/null 2>&1; then
  node -e "JSON.parse(require('fs').readFileSync('$DESTINO/video.json','utf8'))" \
    || error "video.json ha quedado con JSON inválido."
  node -e "JSON.parse(require('fs').readFileSync('$DESTINO/overlays.json','utf8'))" \
    || error "overlays.json ha quedado con JSON inválido."
fi

printf 'Vídeo %s creado: %s\n\n' "$ID" "$DESTINO"
printf 'Siguientes pasos:\n'
printf '  1. Rellenar brief.md antes de escribir el guion.\n'
printf '  2. Crear la tarjeta en Notion con ID=%s y Slug=%s.\n' "$ID" "$SLUG"
printf '  3. Crear la carpeta de media: ~/moore-beyond/media/%s\n' "$ID"
