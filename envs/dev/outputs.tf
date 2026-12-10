output "cluster_name" {
  description = "EKS cluster name"
  value       = module.eks.cluster_name
}

output "cluster_endpoint" {
  description = "EKS cluster API server endpoint"
  value       = module.eks.cluster_endpoint
}

output "karpenter_queue_name" {
  description = "SQS queue name for Karpenter Spot interruption handling"
  value       = module.karpenter.queue_name
}

output "karpenter_node_role_name" {
  description = "IAM role name for EC2 nodes provisioned by Karpenter"
  value       = module.karpenter.node_iam_role_name
}

variable "github_owner" {
  description = "GitHub username or organization name"
  type        = string
  default     = "Angel-Mata"
}

