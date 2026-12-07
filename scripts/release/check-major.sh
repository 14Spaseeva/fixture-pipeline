#!/usr/bin/env bash
# Plan step: a major release only from main. Maintenance branches (release/*) get fixes.
set -euo pipefail
branch=$(git rev-parse --abbrev-ref HEAD)
major=${HERMES_VERSION%%.*}
current=$(git tag -l "${HERMES_COMPONENT}/v*" --merged HEAD | sed "s|.*/v||" | sort -t. -k1,1n -k2,2n -k3,3n | tail -1)
current_major=${current%%.*}
if [[ $branch == release/* && ${major} != "${current_major:-0}" ]]; then
  echo "refusing major release ${HERMES_TAG} on maintenance branch ${branch}" >&2
  exit 1
fi
