provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "hybrid-cloud-interconnect"
      Environment = "lab"
      ManagedBy   = "terraform"
    }
  }
}

module "vpc" {
  source = "../../modules/vpc"

  name                 = "hci-lab"
  cidr_block           = var.vpc_cidr
  azs                  = var.azs
  private_subnet_cidrs = var.private_subnet_cidrs
}
