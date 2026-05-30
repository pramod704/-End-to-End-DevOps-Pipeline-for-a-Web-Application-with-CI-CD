output "cluster_name" {
  description = "EKS cluster name"
  value       = module.eks.cluster_id
}

output "cluster_endpoint" {
  description = "EKS cluster API server endpoint"
  value       = module.eks.cluster_endpoint
}

output "cluster_certificate_authority_data" {
  description = "Base64 encoded EKS cluster certificate authority data"
  value       = module.eks.cluster_certificate_authority_data
}

output "node_group_role_arns" {
  description = "IAM role ARNs for EKS worker nodes"
  value       = module.eks.node_groups["demo_nodes"].iam_role_arn
}
