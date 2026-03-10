variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "alb_controller_role_arn" {
  description = "IAM Role ARN for ALB Controller"
  type        = string
}

variable "external_dns_role_arn" {
  description = "IAM Role ARN for ExternalDNS"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}
