terraform {
  required_version = ">= 1.10.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.80"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.16"
    }
  }

  backend "s3" {
    bucket       = "your-idp-tfstate-bucket"
    key          = "dev/platform-infra/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true # Native S3 state locking (no DynamoDB required)
  }
}

provider "aws" {
  region = var.aws_region
  default_tags {
    tags = {
      Environment = var.env
      ManagedBy   = "terraform"
      Project     = "idp-platform"
    }
  }
}


provider "helm" {
  kubernetes = {
    host                   = module.eks.cluster_endpoint
    cluster_ca_certificate = base64decode(module.eks.cluster_certificate_authority_data)
    exec = {
      api_version = "client.authentication.k8s.io/v1beta1"
      command     = "aws"
      args        = ["eks", "get-token", "--cluster-name", module.eks.cluster_name]
    }
  }
}