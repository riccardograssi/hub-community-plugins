#!/bin/sh
set -eu
arch=$(uname -m)
if [ "$arch" != "aarch64" ]; then
  echo "refusing to publish from ${arch}: the image on the Pi is arm64 and this push would replace it" >&2
  exit 1
fi
root=$(CDPATH= cd -- "$(dirname "$0")/.." && pwd)
hub=ghcr.io/riccardograssi/photoprism:hub
web=ghcr.io/riccardograssi/photoprism:hub-web
docker build -f "$root/src/Dockerfile" -t "$hub" "$root"
docker push "$hub"
docker build -f "$root/src/web/Dockerfile" -t "$web" "$root"
docker push "$web"
echo "$hub"
echo "$web"
