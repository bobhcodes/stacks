#! /bin/sh

docker ps --all --format '{{json .}}' --no-trunc \
    | jq --slurp
