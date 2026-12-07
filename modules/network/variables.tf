variable "name_prefix" {
  type        = string
  description = "Navneprefiks for nettverksressursene, f.eks. madi-iac."

  validation {
    condition     = can(regex("^[a-z0-9-]{3,20}$", var.name_prefix))
    error_message = "name_prefix kan bare inneholde små bokstaver, tall og bindestrek (3–20 tegn)."
  }
}

variable "location" {
  type        = string
  description = "Azure-region"
}

variable "resource_group_name" {
  type        = string
  description = "Navn på ressursgruppen"
}

variable "ssh_source_prefix" {
  type        = string
  description = "Hvor SSH (port 22) er tillatt fra. Aldri \"*\"."
  default     = "VirtualNetwork"
}
