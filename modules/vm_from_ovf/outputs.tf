output "guest_names" {
  value = [for i in range(var.replicas) : format("%s%02d", var.name_prefix, i + 1)]
}
