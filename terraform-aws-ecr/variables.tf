variable "name" {
  description = "Name of the ECR"
  type        = string
}

variable "tags" {
  description = "A map of tags to add to all resources"
  type        = map(string)
  default     = {}
}

variable "custom_ecr_scanning" {
  description = "Enable custom ECR scanning"
  type        = bool
  default     = false
}

variable "scan_type" {
  description = "The type of scan to run. Valid values: 'BASIC', 'ENHANCED'"
  type        = string
  default     = "BASIC"

  validation {
    condition     = contains(["BASIC", "ENHANCED"], var.scan_type)
    error_message = "Invalid scan type. Must be 'BASIC' or 'ENHANCED'"
  }
}

variable "scan_frequency" {
  description = "The frequency of the scan. Valid values: 'CONTINUOUS_SCAN', 'SCAN_ON_PUSH', 'MANUAL'"
  type        = string
  default     = "SCAN_ON_PUSH"

  validation {
    condition     = contains(["CONTINUOUS_SCAN", "SCAN_ON_PUSH", "MANUAL"], var.scan_frequency)
    error_message = "Invalid scan frequency. Must be 'CONTINUOUS_SCAN', 'SCAN_ON_PUSH', or 'MANUAL'"
  }
}

variable "tagged_keep_rules" {
  description = "Per tag pattern retention, evaluated before the keep-last-50 rule: each entry keeps the newest `count` tagged images matching `tag_pattern` (ECR wildcard, e.g. \"*-backend-hub\"). Priorities are 20 + the entry's index."
  type = list(object({
    tag_pattern = string
    count       = number
  }))
  default = []

  validation {
    condition     = length(var.tagged_keep_rules) <= 60 && alltrue([for r in var.tagged_keep_rules : r.count >= 1 && length(trimspace(r.tag_pattern)) > 0])
    error_message = "At most 60 rules (priorities must stay below the keep-last-50 rule at 90), each with a non-empty tag_pattern and count >= 1."
  }
}
