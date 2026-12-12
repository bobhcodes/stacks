#! /bin/sh

PROFILE="${1:?Usage: docker-compose-up.sh <profile> [service]}"
SERVICE="${2:-}"

docker compose \
    --file /opt/repos/stacks/docker-compose.yml \
    --profile "${PROFILE}" \
    up --detach ${SERVICE} \
    2>/dev/nul

docker compose \
    --file /opt/repos/stacks/docker-compose.yml \
    --profile "${PROFILE}" \
    ps \
    ${SERVICE} \
    --format json \
    --no-trunc
