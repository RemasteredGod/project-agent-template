#!/usr/bin/env bash
# Manual or cron-driven safety net: snapshots everything to current branch.
# Usage: ./scripts/checkpoint.sh "optional message"
set -e
msg=${1:-"auto checkpoint"}
git add -A
git diff --cached --quiet && { echo "nothing to checkpoint"; exit 0; }
git commit -m "wip: $msg"
echo "checkpointed: $msg"
