#! /bin/sh

PROFILE="${1:?Usage: docker-compose-pull.sh <profile>}"

docker compose \
    --file /opt/repos/stacks/docker-compose.yml \
    --profile "$PROFILE" \
    pull --quiet \
    2>/dev/nul || true

docker compose \
    --file /opt/repos/stacks/docker-compose.yml \
    --profile "$PROFILE" \
    build --pull --quiet \
    2>/dev/nul || true

docker image ls --digests --format '{{json .}}' --no-trunc \
    | jq --slurp
