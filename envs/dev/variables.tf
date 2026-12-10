variable "aws_region" {
  description = "AWS region where resources will be deployed"
  type        = string
  default     = "us-east-1"
}

variable "env" {
  description = "Deployment environment name"
  type        = string
  default     = "dev"
}

variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
  default     = "idp-dev-eks"
}

variable "github_owner" {
  description = "GitHub username or organization name"
  type        = string
  default     = "Angel-Mata"
}
