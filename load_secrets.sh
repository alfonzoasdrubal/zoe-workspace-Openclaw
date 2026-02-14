#!/usr/bin/env bash
set -euo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &> /dev/null && pwd)"
SECRETS_FILE="$SCRIPT_DIR/secrets/.env"

if [[ ! -f "$SECRETS_FILE" ]]; then
  echo "[load_secrets] No secrets file found at $SECRETS_FILE" >&2
  exit 1
fi

set -a
. "$SECRETS_FILE"
set +a

echo "[load_secrets] Secrets loaded from $SECRETS_FILE"
