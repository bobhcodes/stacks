#! /bin/sh

PROFILE="${1:?Usage: docker-down.sh <profile> [service]}"
SERVICE="${2:-}"

docker compose \
    --file /opt/repos/stacks/docker-compose.yml \
    --profile "${PROFILE}" \
    down --timeout 60 ${SERVICE}
