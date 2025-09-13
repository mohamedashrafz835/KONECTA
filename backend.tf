terraform {
  backend "gcs" {
    bucket  = "terraform-backend-bucket-konectademo"
    prefix  = "terraform/state"
  }
}
