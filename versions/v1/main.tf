terraform {
  required_version = ">= 1.0.0"
}

locals {
  vnet_id    = "vnet-${var.environment}-001"
  subnet_ids = [for i in range(var.subnet_count) : "subnet-${var.environment}-${format("%03d", i + 1)}"]
}
