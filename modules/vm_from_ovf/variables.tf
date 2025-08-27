variable "replicas" {
  type        = number
  description = "Aantal VMs die je wilt uitrollen"
  default     = 1
}

variable "name_prefix" {
  type        = string
  description = "Prefix voor de VM namen"
  default     = "test"
}

variable "disk_store" {
  type        = string
  description = "Naam van de datastore op ESXi"
}

variable "numvcpus" {
  type        = number
  description = "Aantal vCPU's per VM"
  default     = 1
}

variable "memsize" {
  type        = number
  description = "Geheugen in MB per VM"
  default     = 2048
}

variable "ovf_file" {
  type        = string
  description = "Pad of URL van de OVF/OVA"
}

variable "virtual_network" {
  type        = string
  description = "Naam van het virtuele netwerk op ESXi"
}

variable "ssh_username" {
  type        = string
  description = "Linux usernaam om aan te maken in de guest (cloud-init)"
  default     = "student"
}

variable "public_key" {
  type        = string
  description = "SSH public key voor authorized_keys"
  default     = ""
}
