#!/bin/bash
set -euo pipefail
REGION=${1:-us-east-1}
ECR_REPO=${2:-}
if [ -z "$ECR_REPO" ]; then
  echo "Usage: $0 <aws-region> <ecr-repo>"
  exit 1
fi

AWS_ACCOUNT_ID=${AWS_ACCOUNT_ID:-$(aws sts get-caller-identity --query Account --output text)}
if [ -z "$AWS_ACCOUNT_ID" ]; then
  echo "Unable to determine AWS account ID. Ensure AWS credentials are available."
  exit 1
fi

aws ecr get-login-password --region "$REGION" | docker login --username AWS --password-stdin "${AWS_ACCOUNT_ID}.dkr.ecr.${REGION}.amazonaws.com"
docker build -t demo-app:latest .
docker tag demo-app:latest "${ECR_REPO}:latest"
docker push "${ECR_REPO}:latest"
