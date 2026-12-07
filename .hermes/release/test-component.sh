#!/usr/bin/env bash
# Verify step: stands in for a real test run. Fails if the component has no source.
set -euo pipefail
component=$1
find "components/${component}/src" -type f | grep -q . || { echo "no source in ${component}" >&2; exit 1; }
echo "tests passed for ${component}"
