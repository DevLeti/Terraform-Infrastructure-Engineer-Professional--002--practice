terraform {
  required_version = "~> 1.15.0"
}
variable "region_label" {
  type    = string
  default = "japan"
}
locals {
  region_label = upper(var.region_label)
}
resource "terraform_data" "region" {
  input = local.region_label
}
output "region_label" {
  value = terraform_data.region.output
}