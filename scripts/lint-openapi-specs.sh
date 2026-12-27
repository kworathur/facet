#!/bin/sh
# Requires: Node/npx on PATH.
set -e

staged="$(git diff --cached --name-only --diff-filter=ACMR | grep -E '(^|/)(api\.(ya?ml|json))$' || true)"
[ -z "$staged" ] && exit 0

status=0
for f in $staged; do
  echo "[redocly] linting $f"
  npx -y "@redocly/cli@2.53.3" lint "$f" || status=1
done

if [ "$status" -ne 0 ]; then
  echo "[redocly] FAILED — fix error-level findings before committing." >&2
fi
exit $status
