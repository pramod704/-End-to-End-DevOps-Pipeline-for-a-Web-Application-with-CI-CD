# End-to-End DevOps Pipeline for a Web Application with CI/CD

This repository is a sample implementation scaffold for an end-to-end AWS DevOps pipeline with Jenkins, Docker, Terraform, Ansible, Kubernetes (EKS), Prometheus, and Grafana.

## What is included
- `app/`: simple Node.js web app with health endpoint
- `Dockerfile`: Docker image build definition
- `Jenkinsfile`: declarative multi-stage CI/CD pipeline
- `terraform/`: AWS infrastructure modules for VPC and EKS
- `ansible/`: playbook for instance and node configuration
- `k8s/`: Kubernetes manifests and templated deployment
- `monitoring/`: Prometheus and Grafana manifests
- `scripts/`: helpers for Docker/ECR and Kubernetes deployment

## Architecture summary
1. `Jenkins` builds the Docker image and pushes it to `AWS ECR`
2. `Terraform` provisions AWS infrastructure: VPC, subnets, EKS cluster, and worker nodes
3. `Ansible` installs Docker, `kubectl`, and AWS CLI on managed hosts
4. `kubectl` deploys the app and monitoring stack to the EKS cluster
5. `Prometheus` and `Grafana` provide observability for the cluster and app

## Setup
1. Configure AWS credentials in Jenkins and/or your local environment.
2. Update `terraform/backend.tf` with your real S3 state bucket and DynamoDB table name.
3. Update `terraform/variables.tf` for CIDR ranges, instance sizing, and cluster naming.
4. Create the ECR repository and set the repository URI in Jenkins or the pipeline parameter.

## Run locally
```bash
cd "c:/Users/Pramod Singh/OneDrive/Desktop/Devops Notes/Demo"
cd app
npm install
npm test
```

## Jenkins pipeline
- `Build`: installs app dependencies and runs tests
- `Docker Build & Push`: builds image and pushes to AWS ECR
- `Terraform Apply`: provisions VPC/EKS and stores remote state in S3
- `Ansible Configure`: configures servers and installs tools
- `Deploy to EKS`: renders manifests and applies with `kubectl`

## Notes
- `terraform/backend.tf` is configured for S3 remote state. The target bucket must exist before `terraform init`.
- `scripts/render_k8s.sh` uses `envsubst` to replace `${ECR_REPO}` in the deployment template.
- The sample monitoring stack is minimal and intended for proof-of-concept deployment.

## Files of interest
- `Jenkinsfile`
- `terraform/provider.tf`
- `terraform/vpc.tf`
- `terraform/eks.tf`
- `ansible/playbook.yml`
- `k8s/deployment.tpl.yaml`
- `monitoring/prometheus-configmap.yaml`
