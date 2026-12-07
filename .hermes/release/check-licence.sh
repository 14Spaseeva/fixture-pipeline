#!/usr/bin/env bash
# Runs right before the tag. Lists files without a licence header; warns only, in this example.
set -euo pipefail
component=$1
missing=$(grep -rL "SPDX-License-Identifier" "components/${component}/src" || true)
if [[ -n $missing ]]; then
  echo "warning: no licence header in:" >&2
  echo "$missing" >&2
fi
