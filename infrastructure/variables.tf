variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "eu-north-1"
}

variable "project_prefix" {
  description = "Unique prefix for all resources"
  type        = string
  default     = "stacstart-oluwaseyi"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
  default     = "stacstart-oluwaseyi-eks"
}
