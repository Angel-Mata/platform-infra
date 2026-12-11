resource "helm_release" "argocd" {
  name             = "argocd"
  repository       = "https://argoproj.github.io/argo-helm"
  chart            = "argo-cd"
  version          = "7.7.10"
  namespace        = "argocd"
  create_namespace = true

  # Rollback automatically if the release fails
  atomic          = true
  cleanup_on_fail = true
  timeout         = 600

  values = [
    yamlencode({
      global = {
        # Schedule Argo CD components on the hardened system node group
        tolerations = [{
          key      = "CriticalAddonsOnly"
          operator = "Equal"
          value    = "true"
          effect   = "NoSchedule"
        }]
      }
      configs = {
        params = {
          # Enforce TLS at the Argo CD server level
          "server.insecure" = false
        }
      }
      server = {
        service = {
          # Keep internal; expose via port-forward in dev or HTTPS ALB Ingress later
          type = "ClusterIP"
        }
      }
    })
  ]

  depends_on = [module.eks]
}
