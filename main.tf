# ---------------------------
# VPC
# ---------------------------
resource "google_compute_network" "vpc" {
  name                    = var.vpc_name
  auto_create_subnetworks = false
}

# ---------------------------
# Subnets
# ---------------------------
resource "google_compute_subnetwork" "public" {
  name          = "${var.environment}-public-subnet"
  ip_cidr_range = var.public_subnet_cidr
  region        = var.region
  network       = google_compute_network.vpc.id
}

resource "google_compute_subnetwork" "private" {
  name          = "${var.environment}-private-subnet"
  ip_cidr_range = var.private_subnet_cidr
  region        = var.region
  network       = google_compute_network.vpc.id
}

# ---------------------------
# Public VM
# ---------------------------
resource "google_compute_instance" "public_vm" {
  name         = "${var.environment}-public-vm"
  machine_type = var.public_machine_type
  zone         = var.zone_public

  boot_disk {
    initialize_params {
      image = var.public_image
    }
  }

  network_interface {
    subnetwork   = google_compute_subnetwork.public.id
    access_config {} # External IP
  }

  metadata = {
    ssh-keys = "${var.ssh_username}:${var.ssh_public_key}"
  }

  tags = ["public-vm", var.environment]
}

# ---------------------------
# Private VM
# ---------------------------
resource "google_compute_instance" "private_vm" {
  name         = "${var.environment}-private-vm"
  machine_type = var.private_machine_type
  zone         = var.zone_private

  boot_disk {
    initialize_params {
      image = var.private_image
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.private.id
  }

  metadata = {
    ssh-keys = "${var.ssh_username}:${var.ssh_public_key}"
  }

  tags = ["private-vm", var.environment]
}

# ---------------------------
# Firewall Rules
# ---------------------------

# SSH from Internet to Public VM
resource "google_compute_firewall" "allow_ssh" {
  count   = var.allow_ssh ? 1 : 0
  name    = "${var.environment}-allow-ssh"
  network = google_compute_network.vpc.name

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = var.source_ranges
  target_tags   = ["public-vm"]
}

# HTTP from Internet to Public VM
resource "google_compute_firewall" "allow_http" {
  count   = var.allow_http ? 1 : 0
  name    = "${var.environment}-allow-http"
  network = google_compute_network.vpc.name

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }

  source_ranges = var.source_ranges
  target_tags   = ["public-vm"]
}

# SSH from Public VM → Private VM
resource "google_compute_firewall" "allow_private_ssh" {
  count   = var.allow_private_ssh ? 1 : 0
  name    = "${var.environment}-allow-private-ssh"
  network = google_compute_network.vpc.name

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_tags = ["public-vm"]
  target_tags = ["private-vm"]
}
