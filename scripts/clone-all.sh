#!/usr/bin/env bash
# Clones every Stocker component repository next to this umbrella repo's docs.
# Run from the repository root. Existing folders are left untouched.
set -euo pipefail

cd "$(dirname "$0")/.."

repos=(
  stocker-data-collector
  stocker-rest-api
  StockerAndroid
  stocker-trade-panel
)

for repo in "${repos[@]}"; do
  if [ -d "$repo" ]; then
    echo "skip   $repo (already present)"
  else
    echo "clone  $repo"
    git clone "git@github.com:Tribulations/${repo}.git"
  fi
done
