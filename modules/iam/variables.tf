variable "project_id" {
  description = "ID del proyecto de Google Cloud."
  type        = string
}
variable "account_id" {
  description = "Identificador de la cuenta de servicio."
  type        = string
}
variable "display_name" {
  description = "Nombre visible de la cuenta de servicio."
  type        = string
}
variable "description" {
  description = "Descripción de la cuenta."
  type        = string
  default     = "Identidad específica para componentes de Lunara."
}
