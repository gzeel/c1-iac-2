# Module to instantiate one or more guests from an OVF/OVA on ESXi
# Uses cloud-init style `guestinfo` to inject metadata/userdata.

locals {
  templatevars = {
    ssh_username = var.ssh_username
    public_key   = var.public_key
  }
}

resource "esxi_guest" "vm" {
  count        = var.replicas
  guest_name   = format("%s%02d", var.name_prefix, count.index + 1)

  disk_store   = var.disk_store
  numvcpus     = var.numvcpus
  memsize      = var.memsize

  # OVF/OVA source (path or URL)
  ovf_source   = var.ovf_file

  network_interfaces {
    virtual_network = var.virtual_network
  }

  # Inject metadata/userdata via VMware guestinfo keys
  guestinfo = {
    "metadata"           = base64encode(templatefile("${path.module}/metadata.yaml", { name = format("%s%02d", var.name_prefix, count.index + 1) }))
    "metadata.encoding"  = "base64"
    "userdata"           = base64encode(templatefile("${path.module}/userdata.yaml", local.templatevars))
    "userdata.encoding"  = "base64"
  }
}
