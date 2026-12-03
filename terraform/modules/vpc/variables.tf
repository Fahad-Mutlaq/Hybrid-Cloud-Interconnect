variable "name" {
  description = "Name prefix used for all resources in this VPC."
  type        = string
}

variable "cidr_block" {
  description = "IPv4 CIDR block for the VPC. Must not overlap with the on-premises network."
  type        = string

  validation {
    condition     = can(cidrhost(var.cidr_block, 0))
    error_message = "cidr_block must be a valid IPv4 CIDR, for example 10.20.0.0/16."
  }
}

variable "azs" {
  description = "Availability Zones to place the private subnets in (one subnet per AZ)."
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for the private subnets, in the same order as azs."
  type        = list(string)

  validation {
    condition     = alltrue([for c in var.private_subnet_cidrs : can(cidrhost(c, 0))])
    error_message = "Every entry in private_subnet_cidrs must be a valid IPv4 CIDR."
  }
}

variable "flow_log_retention_days" {
  description = "How long to keep VPC Flow Logs in CloudWatch Logs."
  type        = number
  default     = 365
}

variable "tags" {
  description = "Extra tags added to every resource."
  type        = map(string)
  default     = {}
}
