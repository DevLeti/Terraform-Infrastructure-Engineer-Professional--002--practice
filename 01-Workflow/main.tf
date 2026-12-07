terraform {
  required_version = "~> 1.15.0"
}
variable "name" {
  type    = string
  default = "web"
}
locals {
  label = format("dev-%s", var.name)
}
resource "terraform_data" "server" {
  input = local.label
}
output "server_name" {
  value = terraform_data.server.output
}