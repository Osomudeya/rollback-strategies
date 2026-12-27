#!/usr/bin/env bash
# Creates the cluster, builds every version of the app and starts Redis.
# If it stops halfway, fix the problem and run it again.
set -euo pipefail
cd "$(dirname "$0")/.."

for tool in docker kind kubectl curl; do
  command -v "$tool" >/dev/null || { echo "Please install $tool first."; exit 1; }
done
docker info >/dev/null 2>&1 || { echo "Docker is not running. Start it and try again."; exit 1; }

if kind get clusters 2>/dev/null | grep -x rollback >/dev/null; then
  kind export kubeconfig --name rollback
else
  kind create cluster --config kind.yaml
fi
for version in v1 v1.1 v2 v3 v4; do
  ./scripts/build.sh "$version"
done
kubectl --context kind-rollback apply -f k8s/redis.yaml
kubectl --context kind-rollback rollout status deployment/redis --timeout=180s
./scripts/reset.sh
echo "Setup finished."
