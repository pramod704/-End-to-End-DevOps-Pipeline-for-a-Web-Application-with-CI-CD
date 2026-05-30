param(
  [Parameter(Mandatory=$true)]
  [string]$EcrRepo
)
if (-not (Get-Command envsubst -ErrorAction SilentlyContinue)) {
  Write-Error "envsubst is required. Install gettext or run on a Linux subsystem."
  exit 1
}
$env:ECR_REPO = $EcrRepo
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
