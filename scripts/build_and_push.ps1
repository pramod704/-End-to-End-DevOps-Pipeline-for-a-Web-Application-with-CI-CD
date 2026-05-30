param(
  [string]$Region = 'us-east-1',
  [string]$EcrRepo = ''
)
if ($EcrRepo -eq '') { Write-Host "Usage: .\build_and_push.ps1 -Region <region> -EcrRepo <repo>"; exit 1 }
if (-not $env:AWS_ACCOUNT_ID) {
  $env:AWS_ACCOUNT_ID = aws sts get-caller-identity --query Account --output text
}
if (-not $env:AWS_ACCOUNT_ID) {
  Write-Error "Unable to determine AWS account ID. Ensure AWS credentials are available."
  exit 1
}
aws ecr get-login-password --region $Region | docker login --username AWS --password-stdin "${env:AWS_ACCOUNT_ID}.dkr.ecr.$Region.amazonaws.com"
docker build -t demo-app:latest .
docker tag demo-app:latest "$EcrRepo:latest"
docker push "$EcrRepo:latest"
