#!/usr/bin/env bash
# Install ArgoCD in Kubernetes
set -euo pipefail
NAMESPACE=${NAMESPACE:-argocd}
ARGOCD_VERSION=${ARGOCD_VERSION:-v2.10.0}
kubectl create namespace "$NAMESPACE" --dry-run=client -o yaml | kubectl apply -f -
kubectl apply -n "$NAMESPACE" -f   "https://raw.githubusercontent.com/argoproj/argo-cd/$ARGOCD_VERSION/manifests/install.yaml"
echo "Waiting for ArgoCD pods..."
kubectl wait --for=condition=available --timeout=300s deployment/argocd-server -n "$NAMESPACE"
echo "ArgoCD installed. Get admin password:"
echo "  kubectl get secret argocd-initial-admin-secret -n $NAMESPACE -o jsonpath='{.data.password}' | base64 -d"
