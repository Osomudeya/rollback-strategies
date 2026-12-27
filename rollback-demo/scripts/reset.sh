#!/usr/bin/env bash
# Removes the app and puts back two starting tasks in the old format.
set -euo pipefail

# Safety check: only ever delete things in this project's own cluster.
context=$(kubectl config current-context 2>/dev/null || true)
if [ "$context" != "kind-rollback" ]; then
  echo "Stopped. kubectl points at '$context', not at this project's cluster."
  echo "Run this first: kubectl config use-context kind-rollback"
  exit 1
fi

kubectl delete deployment,service,configmap -l app=todo --ignore-not-found
kubectl wait --for=delete pod -l app=todo --timeout=90s
kubectl exec deployment/redis -- redis-cli DEL tasks
kubectl exec deployment/redis -- redis-cli RPUSH tasks "Buy milk|open" "Call the bank|open"
echo "Ready for the next lab."
