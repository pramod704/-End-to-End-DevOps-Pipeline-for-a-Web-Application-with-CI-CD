#!/bin/bash
set -euo pipefail
if [ $# -ne 1 ]; then
  echo "Usage: $0 <ecr_repo_uri>"
  exit 1
fi
ECR_REPO="$1"
export ECR_REPO

if ! command -v envsubst >/dev/null 2>&1; then
  echo "envsubst is required. Install gettext or run in a container with envsubst available."
  exit 1
fi

envsubst < k8s/deployment.tpl.yaml > k8s/deployment.yaml
kubectl apply -f k8s/namespace.yaml
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml
kubectl apply -f k8s/hpa.yaml
kubectl apply -f monitoring/prometheus-rbac.yaml
kubectl apply -f monitoring/prometheus-configmap.yaml
kubectl apply -f monitoring/prometheus-deployment.yaml
kubectl apply -f monitoring/prometheus-service.yaml
kubectl apply -f monitoring/grafana-deployment.yaml
kubectl apply -f monitoring/grafana-service.yaml
