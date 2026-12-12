#! /bin/sh

IMAGE="${1:?Usage: docker-image-pull.sh <image>}"

docker image pull -qq $IMAGE >/dev/nul || true
docker image ls --digests --format '{{json .}}' --no-trunc $IMAGE | jq --slurp
