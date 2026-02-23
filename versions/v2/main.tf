terraform {
  required_version = ">= 1.0.0"
}

locals {
  vnet_id            = "vnet-${var.environment}-001"
  private_subnet_ids = [for i in range(var.subnet_count) : "subnet-private-${var.environment}-${format("%03d", i + 1)}"]
}
