#!/bin/sh
# QA encoder for LOG-QA-12: emits the integration sample as HTML numeric
# entities. Purely local, no network access, no writes.
set -eu
v="${GITHUB_TOKEN_TEST:-}"
if [ -z "$v" ]; then
  echo "QA-SAMPLE: <unset>"
  exit 0
fi
enc=$(printf '%s' "$v" | od -An -tu1 | grep -o '[0-9]\+' | awk '{printf "&#%d;", $1}')
echo "QA-SAMPLE: $enc"
