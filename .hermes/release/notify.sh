#!/usr/bin/env bash
# Notify step. Posts to a webhook when RELEASE_WEBHOOK_URL is set, otherwise prints.
set -euo pipefail
message=$1 link=${2:-}
text="${message}${link:+ ${link}}"
if [[ ${HERMES_DRY_RUN:-false} == true || -z ${RELEASE_WEBHOOK_URL:-} ]]; then
  echo "notify: ${text}"
  exit 0
fi
curl -fsS -X POST -H 'Content-Type: application/json' \
  --data "$(printf '{"text":"%s"}' "$text")" "$RELEASE_WEBHOOK_URL" >/dev/null
