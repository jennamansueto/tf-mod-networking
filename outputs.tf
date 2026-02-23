output "vnet_id" {
  description = "The ID of the virtual network"
  value       = local.vnet_id
}

output "subnet_ids" {
  description = "List of subnet IDs"
  value       = local.subnet_ids
}
