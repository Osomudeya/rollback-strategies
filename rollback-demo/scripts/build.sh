#!/usr/bin/env bash
# Builds one version of the app and loads it into the kind cluster.
# Usage: ./scripts/build.sh v2
set -euo pipefail
cd "$(dirname "$0")/.."
docker build -q -t "rollback-demo:$1" --build-arg "VERSION=$1" app
kind load docker-image "rollback-demo:$1" --name rollback
