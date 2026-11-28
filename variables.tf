variable "location" {
  description = "Primary Azure region for the Landing Zone"
  type        = string
  default     = "centralindia"
}

variable "environment" {
  description = "Environment tag enforced by Azure Policy"
  type        = string
  default     = "prod"
}

variable "owner" {
  description = "Owner tag enforced by Azure Policy"
  type        = string
  default     = "pramod-chougule"
}

variable "hub_vnet_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "spoke_vnet_cidr" {
  type    = string
  default = "10.1.0.0/16"
}
