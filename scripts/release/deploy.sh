#!/usr/bin/env bash
# Publish step for web. Prints what it would deploy; a real one would upload the build.
set -euo pipefail
dry_run=false
if [[ ${1:-} == --dry-run ]]; then dry_run=true; shift; fi
component=$1 version=$2
url="https://example.invalid/${component}/${version}"
if $dry_run; then
  echo "would deploy ${component} ${version} to ${url}"
  exit 0
fi
echo "deployed ${component} ${version} to ${url}"
# Later steps read this as {steps.deploy-web.url}.
echo "url=${url}" >> "${HERMES_OUTPUT:-/dev/null}"
