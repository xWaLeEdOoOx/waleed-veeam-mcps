#!/usr/bin/env bash
# Assembles the build context (both sibling repos) and builds the combined image.
set -euo pipefail
cd "$(dirname "$0")"

GITHUB_REPO="${GITHUB_REPO:-xWaLeEdOoOx}"

mkdir -p sources

for repo in waleed-vbr-mcp waleed-vone-mcp; do
    if [ ! -d "../$repo" ]; then
        echo "Cloning ../$repo ..."
        git clone "https://github.com/$GITHUB_REPO/$repo.git" "../$repo"
    fi
    # Use the local working copy if present, else the clone above.
    rm -rf "sources/$repo"
    cp -R "../$repo" "sources/$repo"
    rm -rf "sources/$repo/.venv" "sources/$repo/.git" "sources/$repo/sources"
done

docker build -t waleed-veeam-mcps:latest -f Dockerfile .
echo "Built waleed-veeam-mcps:latest"