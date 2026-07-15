variable "aws_region" {
  type        = string
  default     = "us-east-1"
  description = "AWS region to deploy resources"
}

variable "app_name" {
  type        = string
  default     = "django-crm"
  description = "Application name used for resource naming"
}

variable "db_password" {
  type        = string
  sensitive   = true
  default     = "SuperSecurePass123!"
  description = "Password for the PostgreSQL database"
}