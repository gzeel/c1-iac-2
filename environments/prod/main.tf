provider "esxi" {
      esxi_hostname = var.esxi_hostname
      esxi_hostport = var.esxi_hostport
      esxi_hostssl  = var.esxi_hostssl
      esxi_username = var.esxi_username
      esxi_password = var.esxi_password
    }

    module "vm" {
      source          = "../../modules/vm_from_ovf"
      replicas        = var.replicas
      name_prefix     = var.name_prefix
      disk_store      = var.disk_store
      numvcpus        = var.numvcpus
      memsize         = var.memsize
      ovf_file        = var.ovf_file
      virtual_network = var.virtual_network
      ssh_username    = var.ssh_username
      public_key      = var.public_key
    }

    output "guest_names" {
      value = module.vm.guest_names
    }
