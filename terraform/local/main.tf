provider "kubernetes" {
  config_path    = var.kubeconfig_path
  config_context = var.kubecontext
}

resource "kubernetes_namespace" "platform" {
  metadata {
    name = var.platform_namespace
    labels = {
      managed-by = "terraform"
      project    = "cloud-native-cicd-automation-platform"
    }
  }
}