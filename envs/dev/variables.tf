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

variable "allowed_eks_cidrs" {
  description = "List of CIDR blocks allowed to access the EKS public API endpoint"
  type        = list(string)
  default     = ["YOUR_PUBLIC_IP/32"] # Replace with your IP/VPN CIDR
}

