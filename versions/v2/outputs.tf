output "vnet_id" {
  description = "The ID of the virtual network"
  value       = local.vnet_id
}

output "private_subnet_ids" {
  description = "List of private subnet IDs (renamed from subnet_ids in v1)"
  value       = local.private_subnet_ids
}
