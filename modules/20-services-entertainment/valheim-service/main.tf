terraform {
  required_providers {
    dotenv = {
      source = "germanbrew/dotenv"
    }
  }
}

locals {
  container_name    = "valheim"
  image             = "ghcr.io/community-valheim-tools/valheim-server"
  tag               = var.image_tag
  env_file          = "${path.module}/.env"
  internal_port     = 9001
  env_vars = {
    SERVER_NAME="The Scrubbs"
    WORLD_NAME="Scrubbies"
    SERVER_PASS="jewoo"
    ADMINLIST_IDS="76561198048265585 76561198063201952 76561197993442517"
    UPDATE_CRON="59 23 * * 0"
    UPDATE_IF_IDLE="true"
    TZ=var.timezone
    VALHEIM_PLUS="true"
    SUPERVISOR_HTTP="true"
    SUPERVISOR_HTTP_PASS=provider::dotenv::get_by_key("SUPERVISOR_HTTP_PASS", local.env_file)
  }
}

module "valheim" {
  source         = "../../10-generic/docker-service"
  container_name = local.container_name
  image          = local.image
  tag            = local.tag
  networks       = var.networks
  env_vars       = local.env_vars
  restart_policy = "always"
  ports = [
    {
      internal = 2456
      external = 2456
      protocol = "udp"
    },
    {
      internal = 2457
      external = 2457
      protocol = "udp"
    },
  ]
  volumes = [
    {
      host_path      = "${var.volume_path}/${local.container_name}/config"
      container_path = "/config"
      read_only      = false
    },
    {
      host_path      = "${var.volume_path}/${local.container_name}/data"
      container_path = "/opt/valheim"
      read_only      = false
    }
  ]
}


output "service_definition" {
  description = "General service definition with optional ingress configuration"
  value = {
    name         = local.container_name
    primary_port = local.internal_port
    endpoint     = "http://${local.container_name}:${local.internal_port}"
    subdomains   = ["valheim"]
  }
}
