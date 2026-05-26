variable "zone_name" {
  description = "Domain name for the hosted zone"
  type        = string
  validation {
    condition     = length(var.zone_name) > 0
    error_message = "zone_name must not be empty."
  }
}

variable "comment" {
  description = "Comment for the hosted zone"
  type        = string
  default     = null
}

variable "vpc_id" {
  description = "VPC ID for private hosted zone (null for public)"
  type        = string
  default     = null
}

variable "force_destroy" {
  description = "Whether to destroy zone even if it has records"
  type        = bool
  default     = false
}
