variable "aws_region" {
  description = "AWS region for the lab."
  type        = string
  default     = "eu-central-1"
}

variable "vpc_cidr" {
  description = "CIDR block for the lab VPC. Keep it different from the on-premises range."
  type        = string
  default     = "10.20.0.0/16"
}

variable "azs" {
  description = "Availability Zones to use. Listed explicitly so the lab always lands in the same AZs. Update them if you change aws_region."
  type        = list(string)
  default     = ["eu-central-1a", "eu-central-1b"]
}

variable "private_subnet_cidrs" {
  description = "Private subnet CIDRs, one per Availability Zone (same order as azs)."
  type        = list(string)
  default     = ["10.20.1.0/24", "10.20.2.0/24"]
}
