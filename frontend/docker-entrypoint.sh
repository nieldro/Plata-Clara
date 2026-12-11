#!/bin/sh
# Arma BACKEND_URL (si no vino ya completa, p. ej. "http://backend:8000" en docker-compose) a partir de
# BACKEND_HOSTNAME (lo que da Render con "https://" delante) y sustituye la plantilla de nginx antes de arrancar.
set -e

: "${BACKEND_URL:=https://${BACKEND_HOSTNAME:?Define BACKEND_URL o BACKEND_HOSTNAME}}"
export BACKEND_URL

envsubst '${BACKEND_URL}' < /etc/nginx/templates/default.conf.template > /etc/nginx/conf.d/default.conf

exec nginx -g 'daemon off;'
