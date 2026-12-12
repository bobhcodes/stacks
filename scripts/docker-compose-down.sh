#! /bin/sh

PROFILE="${1:?Usage: docker-compose-down.sh <profile> [service]}"
SERVICE="${2:-}"

docker compose \
    --file /opt/repos/stacks/docker-compose.yml \
    --profile "${PROFILE}" \
    down ${SERVICE} \
    2>/dev/nul
