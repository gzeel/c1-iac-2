# ESXi credentials / endpoint
    variable "esxi_hostname" { type = string }
    variable "esxi_hostport" { type = number  default = 443 }
    variable "esxi_hostssl"  { type = bool    default = true }
    variable "esxi_username" { type = string }
    variable "esxi_password" { type = string  sensitive = true }

    # Workload
    variable "replicas"      { type = number  default = 1 }
    variable "name_prefix"   { type = string  default = "test" }
    variable "disk_store"    { type = string }
    variable "numvcpus"      { type = number  default = 1 }
    variable "memsize"       { type = number  default = 2048 }
    variable "ovf_file"      { type = string }
    variable "virtual_network" { type = string }
    variable "ssh_username"  { type = string  default = "student" }
    variable "public_key"    { type = string  default = "" }
