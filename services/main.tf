locals {
  module_dir  = "../modules"
  root_volume = module.system_globals.volume_host
  volume_host = "${module.system_globals.volume_host}/appconfig"
}

module "system_globals" {
  source = "${local.module_dir}/00-globals/system"
}

module "infrastructure_int" {
  source     = "../modules/01-networking/network-service"
  name       = "infrastructure_int"
  subnet     = "10.100.0.0/24"
  driver     = "bridge"
  attachable = true
  options = {
    "isolate" : false
  }
}

module "jellyfin" {
  source      = "${local.module_dir}/20-services-entertainment/jellyfin-service"
  volume_path = "${local.root_volume}/jellyfin"
  networks    = [module.infrastructure_int.name]
}

module "authentik" {
  source      = "${local.module_dir}/30-services-software/authentik-service"
  volume_path = "${local.root_volume}/authentik"
  networks    = [module.infrastructure_int.name]
}

module "tandoor" {
  source      = "${local.module_dir}/30-services-software/tandoor-service"
  volume_path = "${local.root_volume}/tandoor"
  networks    = [module.infrastructure_int.name]
}

module "coder" {
  source      = "${local.module_dir}/30-services-software/coder-service"
  volume_path = "${local.root_volume}/coder"
  networks    = [module.infrastructure_int.name]
}

module "gitea" {
  source      = "${local.module_dir}/30-services-software/git-service"
  volume_path = "${local.root_volume}/gitea"
  networks    = [module.infrastructure_int.name]
}

module "vaultwarden" {
  source = "${local.module_dir}/30-services-software/vaultwarden-service"
  volume_path = "${local.root_volume}/vaultwarden"
  networks    = [module.infrastructure_int.name]
}

module "kopia" {
  source = "${local.module_dir}/30-services-software/kopia-service"
  volume_path = "${local.root_volume}/kopia"
  networks    = [module.infrastructure_int.name]
}

module "dawarich" {
  source = "${local.module_dir}/30-services-software/dawarich-service"
  volume_path = "${local.root_volume}/dawarich"
  networks    = [module.infrastructure_int.name]
}

module "headplane" {
  source = "${local.module_dir}/30-services-software/headplane-service"
  volume_path = "${local.root_volume}/vpn"
  networks    = [module.infrastructure_int.name]
}

module "headscale" {
  source = "${local.module_dir}/30-services-software/headscale-service"
  volume_path = "${local.root_volume}/vpn"
  networks    = [module.infrastructure_int.name]
}

module "arma3" {
  source = "${local.module_dir}/20-services-entertainment/arma-service"
  volume_path = "${local.root_volume}/arma3"
  networks    = [module.infrastructure_int.name]
}

module "romm" {
  source = "${local.module_dir}/20-services-entertainment/romm-service"
  volume_path = "${local.root_volume}/romm"
  networks    = [module.infrastructure_int.name]
}