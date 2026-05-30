module "eks" {
  source          = "terraform-aws-modules/eks/aws"
  version         = "~> 19.0"

  cluster_name    = var.cluster_name
  cluster_version = var.cluster_version
  subnets         = module.vpc.private_subnets
  vpc_id          = module.vpc.vpc_id

  manage_aws_auth = true
  create_oidc_provider = true

  node_groups = {
    demo_nodes = {
      desired_capacity = var.desired_capacity
      min_capacity     = var.min_capacity
      max_capacity     = var.max_capacity
      instance_types   = [var.node_instance_type]
      additional_tags = {
        Environment = var.environment
      }
    }
  }

  tags = {
    Environment = var.environment
    Project     = "demo-devops-pipeline"
  }
}
