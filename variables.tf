variable "region" {
  description = "AWS region to deploy into."
  type        = string
  default     = "us-east-1"
}

variable "project" {
  description = "Short project name, used as a prefix for every resource."
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,20}$", var.project))
    error_message = "project must be 3-21 lowercase letters, digits or hyphens, starting with a letter."
  }
}

variable "enable_access_logs" {
  description = "Create a separate bucket that receives S3 server access logs."
  type        = bool
  default     = true
}

variable "enable_reports" {
  description = "Publish the weekly reports bucket."
  type        = bool
  default     = true
}
