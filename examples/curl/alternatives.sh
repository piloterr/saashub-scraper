#!/usr/bin/env bash
# SaaSHub Alternatives API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./alternatives.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/saashub/alternatives" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://saashub.com/notion-alternatives
