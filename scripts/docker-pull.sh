#! /bin/sh

PROFILE="${1:?Usage: docker-pull.sh <profile>}"

docker compose \
    --file /opt/repos/stacks/docker-compose.yml \
    --profile "$PROFILE" \
    pull

docker compose \
    --file /opt/repos/stacks/docker-compose.yml \
    --profile "$PROFILE" \
    build --pull
