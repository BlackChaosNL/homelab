terraform {
  required_providers {
    dotenv = {
      source = "germanbrew/dotenv"
    }
  }
}

locals {
  container_name = "headplane"
  image          = "ghcr.io/tale/headplane"
  tag            = var.image_tag
  internal_port  = 3000
}

module "headplane" {
    source         = "../../10-generic/docker-service"
    container_name = local.container_name
    image          = local.image
    tag            = local.tag
    volumes        = [
        {
            host_path = "${var.volume_path}/vpn/config"
            container_path = "/etc/headscale"
            read_only = false
        },
        {
            host_path = "${var.volume_path}/vpn/lib"
            container_path = "/var/lib/headscale"
            read_only = false
        }
    ]
    networks       = concat(var.networks)
    restart_policy = "always"
}

output "service_definition" {
  description = "General service definition with optional ingress configuration"
  value = {
    name         = local.container_name
    primary_port = local.internal_port
    endpoint     = "http://${local.container_name}:${local.internal_port}"
    subdomains   = ["vpn"]
  }
}