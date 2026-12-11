locals {
  services = jsondecode(file("${path.module}/services.json"))
}

# Provision ECR repository and EKS Pod Identity per service registered in services.json
module "api_resources" {
  for_each = local.services
  source   = "../../modules/api-base"

  cluster_name = module.eks.cluster_name
  service_name = each.key
  namespace    = each.value.namespace
}
