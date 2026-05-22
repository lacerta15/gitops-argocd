#!/usr/bin/env bash
# Force sync all ArgoCD apps
set -euo pipefail
NAMESPACE=${NAMESPACE:-argocd}
argocd login localhost:8080   --username admin   --password "$(kubectl get secret argocd-initial-admin-secret -n $NAMESPACE -o jsonpath='{.data.password}' | base64 -d)"   --insecure

echo "Apps before sync:"
argocd app list

echo "Syncing all apps..."
argocd app list -o name | xargs -I{} argocd app sync {}
echo "All apps synced."
