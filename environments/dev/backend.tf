
terraform {
  backend "gcs" {
    bucket = "lunara-terraform-state-548871935790"
    prefix = "terraform/dev"
  }
}
