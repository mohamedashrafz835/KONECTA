output "public_instance_ip" {
  description = "External IP of the public instance"
  value       = google_compute_instance.public_vm.network_interface[0].access_config[0].nat_ip
}

output "private_instance_ip" {
  description = "Internal IP of the private instance"
  value       = google_compute_instance.private_vm.network_interface[0].network_ip
}
