#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
umask 077
if [[ ! -e .env ]]; then
  printf 'MYSQL_PASSWORD=%s\nMYSQL_ROOT_PASSWORD=%s\n' \
    "$(openssl rand -hex 24)" "$(openssl rand -hex 24)" > .env
fi
mkdir -p certs
if [[ ! -e certs/andrii-lys.key && ! -e certs/andrii-lys.crt ]]; then
  openssl req -x509 -newkey rsa:2048 -sha256 -days 365 -nodes \
    -subj '/C=UA/ST=Lviv/L=Lviv/O=LPNU/OU=CAD/CN=andrii-lys.local' \
    -addext 'subjectAltName=DNS:andrii-lys.local' \
    -keyout certs/andrii-lys.key -out certs/andrii-lys.crt
fi
test -s certs/andrii-lys.key && test -s certs/andrii-lys.crt
docker compose version
docker info >/dev/null
docker compose config --quiet
docker compose up -d
docker compose ps
docker compose exec -T webserver-lys nginx -t
curl --retry 12 --retry-all-errors --retry-delay 2 --resolve andrii-lys.local:80:127.0.0.1 \
  -fsSI http://andrii-lys.local/
curl --retry 12 --retry-all-errors --retry-delay 2 --resolve andrii-lys.local:443:127.0.0.1 \
  --cacert certs/andrii-lys.crt -fsSI https://andrii-lys.local/
printf '\nДля браузера додайте 127.0.0.1 andrii-lys.local до hosts.\nПісля перевірки: docker compose down\n'
