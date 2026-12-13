#!/usr/bin/env bash
# ✦ OrigamiPop: imagined by a human, built by AI.
# Rent roll PDF to JSON in three calls. Needs curl and jq.
set -euo pipefail
BASE=https://api.origamipop.app

# 1. A key with 5 free reads. No sign-up, no card. Shown once: keep it somewhere safe, never in git.
: "${ORIGAMIPOP_KEY:=$(curl -s -X POST "$BASE/v1/keys/free" | jq -r .api_key)}"

# 2. Send the file. ?wait=50 returns the finished read in one call (202 if it is still running).
READ=$(curl -s -X POST "$BASE/v1/reads?wait=50" -H "Authorization: Bearer $ORIGAMIPOP_KEY" -F "file=@${1:-sample-rent-roll.pdf}")
ID=$(echo "$READ" | jq -r .id)

# 3. Poll until done or failed.
while [ "$(echo "$READ" | jq -r .status)" = queued ] || [ "$(echo "$READ" | jq -r .status)" = running ]; do
  sleep 4
  READ=$(curl -s "$BASE/v1/reads/$ID" -H "Authorization: Bearer $ORIGAMIPOP_KEY")
done
echo "$READ" | jq '{status, summary, checks: .verification.checks}'
# CSV or XLSX of the same read: GET $BASE/v1/reads/$ID?format=csv (or xlsx). Results are deleted after 1 hour.
