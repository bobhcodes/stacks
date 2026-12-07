#! /bin/sh

PROFILE="${1:?Usage: docker-up.sh <profile> [service]}"
SERVICE="${2:-}"

docker compose \
    --file /opt/repos/stacks/docker-compose.yml \
    --profile "${PROFILE}" \
    up --detach --timeout 60 ${SERVICE}
