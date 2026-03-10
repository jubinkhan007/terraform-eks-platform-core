resource "helm_release" "gatekeeper" {
  name       = "gatekeeper"
  repository = "https://open-policy-agent.github.io/gatekeeper/charts"
  chart      = "gatekeeper"
  namespace  = "gatekeeper-system"
  create_namespace = true

  set {
    name  = "replicas"
    value = 2
  }
}

# Example: Pod Security Standards (Baseline)
# These would typically be implemented using ConstraintTemplates and Constraints
# For brevity, I'll mention them in docs and implement a simple one if possible via kubernetes_manifest
