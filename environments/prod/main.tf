# Plantilla de referencia. No aplicar hasta definir importación,
# backend remoto, permisos mínimos y protección de recursos existentes.
module "lunara_functions_identity" {
  source       = "../../modules/iam"
  project_id   = var.project_id
  account_id   = "lunara-functions-prod"
  display_name = "Lunara Functions - Producción"
  description  = "Identidad propuesta para funciones de Lunara en producción."
}
