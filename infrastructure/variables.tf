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
  description = "Password for the PostgreSQL database. Do not hard-code this value here."

  # Ensures the password meets a basic strength rule before deploying
  validation {
    condition     = length(var.db_password) >= 8
    error_message = "The database password must be at least 8 characters long."
  }
}