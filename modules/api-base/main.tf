variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
}

variable "service_name" {
  description = "Name of the API service"
  type        = string
}

variable "namespace" {
  description = "Kubernetes namespace where the API will be deployed"
  type        = string
}

# 1. ECR repository with vulnerability scanning and lifecycle policy
resource "aws_ecr_repository" "this" {
  name                 = var.service_name
  image_tag_mutability = "IMMUTABLE"
  force_delete         = true

  image_scanning_configuration {
    scan_on_push = true
  }
}

resource "aws_ecr_lifecycle_policy" "this" {
  repository = aws_ecr_repository.this.name
  policy = jsonencode({
    rules = [{
      rulePriority = 1
      description  = "Keep only the last 10 images"
      selection = {
        tagStatus   = "any"
        countType   = "imageCountMoreThan"
        countNumber = 10
      }
      action = { type = "expire" }
    }]
  })
}

# 2. IAM Role + EKS Pod Identity association for the API ServiceAccount
resource "aws_iam_role" "pod_role" {
  name = "${var.cluster_name}-${var.service_name}-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = "pods.eks.amazonaws.com" }
      Action    = ["sts:AssumeRole", "sts:TagSession"]
    }]
  })
}

resource "aws_eks_pod_identity_association" "this" {
  cluster_name    = var.cluster_name
  namespace       = var.namespace
  service_account = var.service_name
  role_arn        = aws_iam_role.pod_role.arn
}
