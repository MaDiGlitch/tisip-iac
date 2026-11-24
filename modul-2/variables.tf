variable "location" {
  type        = string
  description = "Azure-region for ressursgruppen"
  default     = "westeurope"
}
variable "name_prefix" {
    type = string
    description = "Navneprefiks for ressursgruppen"
    default = "madi"
}
