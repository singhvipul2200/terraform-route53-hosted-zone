# =========================
# variables.tf
# =========================

variable "aws_region" {
  description = "AWS region where resources will be managed"
  type        = string
  default     = "us-east-1"
}

variable "hosted_zone_name" {
  description = "Public Route53 Hosted Zone name"
  type        = string
  default     = "kubevpro.jktravelgo.biz"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "production"
}