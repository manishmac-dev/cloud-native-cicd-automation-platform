variable "kubeconfig_path" {
  description = "Path to kubeconfig file"
  type        = string
  default     = "~/.kube/config"
}

variable "kubecontext" {
  description = "Kubernetes context name"
  type        = string
  default     = "minikube"
}

variable "platform_namespace" {
  description = "Namespace managed by Terraform"
  type        = string
  default     = "devops-platform"
}