output "namespace_name" {
  description = "Created Kubernetes namespace"
  value       = kubernetes_namespace.platform.metadata[0].name
}