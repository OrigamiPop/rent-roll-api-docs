#!/usr/bin/env bash
# ✦ OrigamiPop: imagined by a human, built by AI.
# Compare a finished rent roll read with a finished T-12 read. Free: uses no read. Results warn, never fail.
# Usage: ./cross_check.sh rd_<rent roll read> rd_<T-12 read>
set -euo pipefail
curl -s "https://api.origamipop.app/v1/crosscheck?rent_roll=$1&t12=$2" -H "Authorization: Bearer $ORIGAMIPOP_KEY" | jq .
