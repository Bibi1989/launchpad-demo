variable "environment_id" {
  description = "Stable identifier for the ephemeral environment"
  type        = string
}

variable "owner" {
  description = "Governance owner tag"
  type        = string
  default     = "launchpad"
}

variable "created_by" {
  description = "Governance creator tag"
  type        = string
  default     = "launchpad-control-plane"
}

variable "ttl_expiration" {
  description = "RFC3339 timestamp after which this environment should be reaped"
  type        = string
  default     = "unset"
}

variable "project_id" {
  type = string
}

variable "region" {
  type = string
}

variable "network" {
  type    = string
  default = "default"
}
