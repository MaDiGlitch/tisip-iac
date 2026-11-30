variable "location" {
  type        = string
  description = "Azure-region for ressursgruppen"
  default     = "westeurope"
}
variable "kortnavn" {
  type        = string
  description = "Personlig kortnavn"
}

variable "student_id" {
  type = string
  description = "Studentens id"
}

variable "project" {
  type        = string
  description = "Prosjektnavn"
}
variable "ssh_public_key" {
  description = "Offentlig SSH-nøkkel for admin-brukeren på VM-en"
  type        = string
  # Ikke sensitive: en offentlig nøkkel er ikke en hemmelighet
}

variable "nsg_rules" {
  description = "Innkommende regler NSG-en skal generere"
  type = list(object({
    name     = string
    priority = number
    port     = string
  }))
  default = [
    { name = "allow_ssh", priority = 100, port = "22" },
  ]
}