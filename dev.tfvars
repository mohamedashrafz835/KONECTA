project_id = "konectademo"
region     = "us-central1"
zone_public  = "us-central1-a"
zone_private = "us-central1-b"

environment = "dev"
owner       = "your-name"

vpc_name            = "dev-vpc"
vpc_cidr            = "10.0.0.0/16"
public_subnet_cidr  = "10.0.1.0/24"
private_subnet_cidr = "10.0.2.0/24"

public_machine_type  = "e2-micro"
private_machine_type = "e2-micro"

public_image  = "debian-cloud/debian-11"
private_image = "debian-cloud/debian-11"

tags = {
  Project = "terraform-gcp-demo"
}

# Firewall control
allow_ssh         = true
allow_http        = true
allow_private_ssh = true
source_ranges     = ["0.0.0.0/0"]

ssh_username   = "gcpuser"

ssh_public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDYlMnbQ5JZONNnjyRcv5Hdv8NSmdcfoEDi... your_email@example.com"
