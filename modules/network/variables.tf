variable "name_prefix" {
  type        = string
  description = "Navneprefiks for nettverksressursene"
}

variable "location" {
  type        = string
  description = "Azure-region"
}

variable "resource_group_name" {
  type        = string
  description = "Navn på ressursgruppen"
}