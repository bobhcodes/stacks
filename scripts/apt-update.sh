#! /bin/sh

(apt list -qq --upgradable 2>/dev/nul || true) \
    | jq --raw-input \
    | jq --slurp
