#!/usr/bin/env bash
set -euo pipefail

cd /workspace

# Home Assistant's startup installs runtime dependencies in Python's user site.
# Ensure it exists before starting HA, without changing the shared script.
user_site="$(python3 -m site --user-site)"
mkdir -p "$user_site"

exec ./scripts/starts_ha.sh
