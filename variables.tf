terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 5.0"
    }
  }
  required_version = ">= 1.3.0"
}

provider "google" {
  project = var.project_id
  region  = var.region
}

# Provider project & region
variable "project_id" {
  description = "GCP project ID"
  type        = string
}

variable "region" {
  description = "GCP region"
  type        = string
}

variable "zone_public" {
  description = "Zone for public instance"
  type        = string
}

variable "zone_private" {
  description = "Zone for private instance"
  type        = string
}

variable "environment" {
  description = "Environment tag (dev/prod)"
  type        = string
}

variable "owner" {
  description = "Owner tag"
  type        = string
}

# VPC & subnets
variable "vpc_name" {
  description = "Name of the VPC"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
}

variable "public_subnet_cidr" {
  description = "Public subnet CIDR"
  type        = string
}

variable "private_subnet_cidr" {
  description = "Private subnet CIDR"
  type        = string
}

# VM settings
variable "public_machine_type" {
  description = "Machine type for public VM"
  type        = string
}

variable "private_machine_type" {
  description = "Machine type for private VM"
  type        = string
}

variable "public_image" {
  description = "Image for the public VM (e.g., debian-cloud/debian-11)"
  type        = string
}

variable "private_image" {
  description = "Image for the private VM (e.g., debian-cloud/debian-11)"
  type        = string
}

# Resource tags
variable "tags" {
  description = "Tags to attach to resources"
  type        = map(string)
  default     = {}
}

# Firewall rules
variable "allow_ssh" {
  description = "Allow SSH access (port 22) to public VM"
  type        = bool
  default     = true
}

variable "allow_http" {
  description = "Allow HTTP access (port 80) to public VM"
  type        = bool
  default     = true
}

variable "source_ranges" {
  description = "CIDR ranges allowed to access public VM"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "allow_private_ssh" {
  description = "Allow SSH from public VM to private VM"
  type        = bool
  default     = true
}

variable "ssh_username" {
  description = "Username for SSH access"
  type        = string
  default     = "gcpuser"
}

variable "ssh_public_key" {
  description = "Public SSH key content"
  type        = string
}
