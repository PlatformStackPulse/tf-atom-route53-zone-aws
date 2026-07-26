# -----------------------------------------------------------------------------
# Module-Specific Variables
#
# Note: Standard labeling variables (enabled, namespace, tenant, environment,
# stage, name, delimiter, attributes, tags, label_order, etc.) are provided
# by context.tf via the tf-label module.
# -----------------------------------------------------------------------------

variable "zone_name" {
  description = "The DNS domain name of the Route53 hosted zone (e.g. example.com)."
  type        = string

  validation {
    condition     = length(var.zone_name) > 0 && can(regex("^[a-zA-Z0-9.-]+$", var.zone_name))
    error_message = "zone_name must be a non-empty valid DNS domain name."
  }
}

variable "comment" {
  description = "Comment to associate with the hosted zone."
  type        = string
  default     = "Managed by Terraform"
}

variable "force_destroy" {
  description = "Whether to destroy all records in the zone when destroying the zone."
  type        = bool
  default     = false
}
