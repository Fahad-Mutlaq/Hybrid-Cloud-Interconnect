output "vpc_id" {
  description = "ID of the lab VPC."
  value       = module.vpc.vpc_id
}

output "private_subnet_ids" {
  description = "IDs of the private subnets."
  value       = module.vpc.private_subnet_ids
}

output "flow_log_group_name" {
  description = "Where to find the VPC Flow Logs."
  value       = module.vpc.flow_log_group_name
}
