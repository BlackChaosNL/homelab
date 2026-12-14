terraform {
  required_providers {
    dotenv = {
      source = "germanbrew/dotenv"
    }
  }
}

locals {
  container_name           = "headscale"
  image                    = "ghcr.io/juanfont/headscale"
  tag                      = var.image_tag
  internal_port            = 443
}

module "headscale" {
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
    ports          = [ 
      {
        internal = 3478
        external = 3478
        protocol = "udp"
      }
    ]
    networks       = concat(var.networks)
    restart_policy = "always"
    command        = [ "serve" ]
}

output "service_definition" {
  description = "General service definition with optional ingress configuration"
  value = {
    name         = local.container_name
    primary_port = local.internal_port
    endpoint     = "http://${local.container_name}:${local.internal_port}"
    subdomains   = ["hades"]
  }
}