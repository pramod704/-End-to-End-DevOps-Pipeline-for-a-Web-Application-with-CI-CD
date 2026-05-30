terraform {
  backend "s3" {
    bucket         = var.state_bucket_name
    key            = "demo/terraform.tfstate"
    region         = var.region
    encrypt        = true
    dynamodb_table = var.state_lock_table_name
  }
}
