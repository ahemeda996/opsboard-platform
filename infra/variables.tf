variable "region" {
  description = "AWS region for everything in this stack"
  type        = string
  default     = "us-east-1"
}

variable "cluster_name" {
  description = "EKS cluster name, also used as the resource prefix"
  type        = string
  default     = "opsboard"
}

variable "cluster_version" {
  description = "Kubernetes version; must be in EKS standard support"
  type        = string
  default     = "1.36"
}
