output "service_definitions" {
  description = "Service definitions for all services"
  value = [
    module.jellyfin.service_definition,
    module.authentik.service_definition,
    module.tandoor.service_definition,
    module.coder.service_definition,
    module.gitea.service_definition,
    module.vaultwarden.service_definition,
    module.kopia.service_definition,
    module.dawarich.service_definition,
    module.headplane.service_definition,
    module.headscale.service_definition,
    module.arma3.service_definition,
    module.romm.service_definition,
  ]
}

output "infrastructure_int" {
  description = "The internal infrastructure network"
  value       = module.infrastructure_int
}