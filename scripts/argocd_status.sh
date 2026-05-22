#!/usr/bin/env bash
# Show ArgoCD app health status
set -euo pipefail
kubectl get applications -n argocd -o custom-columns='NAME:.metadata.name,SYNC:.status.sync.status,HEALTH:.status.health.status,REPO:.spec.source.repoURL'
