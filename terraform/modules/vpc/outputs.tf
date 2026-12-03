output "vpc_id" {
  description = "ID of the VPC."
  value       = aws_vpc.this.id
}

output "vpc_cidr_block" {
  description = "CIDR block of the VPC."
  value       = aws_vpc.this.cidr_block
}

output "private_subnet_ids" {
  description = "IDs of the private subnets."
  value       = aws_subnet.private[*].id
}

output "private_route_table_id" {
  description = "Route table used by the private subnets. VPN routes will be propagated here."
  value       = aws_route_table.private.id
}

output "flow_log_group_name" {
  description = "CloudWatch Logs group that receives the VPC Flow Logs."
  value       = aws_cloudwatch_log_group.flow_logs.name
}
