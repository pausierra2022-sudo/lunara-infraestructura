module "lunara_functions_identity" {
  source       = "../../modules/iam"
  project_id   = var.project_id
  account_id   = "lunara-functions-dev"
  display_name = "Lunara Functions - Desarrollo"
  description  = "Identidad propuesta para funciones de Lunara en desarrollo."
}

resource "google_project_iam_member" "firestore_access" {
  project = var.project_id
  role    = "roles/datastore.user"
  member  = "serviceAccount:${module.lunara_functions_identity.email}"
}


# API necesarias para la arquitectura Serverless y Event-Driven
locals {
  required_apis = [
    "cloudfunctions.googleapis.com",
    "run.googleapis.com",
    "eventarc.googleapis.com",
    "cloudbuild.googleapis.com",
    "artifactregistry.googleapis.com",
    "pubsub.googleapis.com"
  ]
}

# Habilitación de las API en el proyecto de desarrollo
resource "google_project_service" "required_apis" {
  for_each = toset(local.required_apis)

  project = var.project_id
  service = each.value

  disable_on_destroy = false
}


# Base de datos Firestore independiente para desarrollo
resource "google_firestore_database" "lunara_dev" {
  project     = var.project_id
  name        = "(default)"
  location_id = var.region
  type        = "FIRESTORE_NATIVE"

  delete_protection_state = "DELETE_PROTECTION_ENABLED"
  deletion_policy         = "ABANDON"

  depends_on = [
    google_project_service.required_apis
  ]
}

# Bucket para almacenar archivos CSV de Lunara
resource "google_storage_bucket" "lunara_csv" {
  name          = "lunara-iac-desarrollo-csv-548871935790"
  project       = var.project_id
  location      = var.region
  storage_class = "STANDARD"

  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"

  force_destroy = false
}

# Bucket independiente para almacenar el estado remoto de Terraform.
resource "google_storage_bucket" "terraform_state" {
  name          = "lunara-terraform-state-548871935790"
  project       = var.project_id
  location      = var.region
  storage_class = "STANDARD"

  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"

  versioning {
    enabled = true
  }

  lifecycle {
    prevent_destroy = true
  }

  force_destroy = false
}


# Permiso para cargar archivos CSV en Cloud Storage
resource "google_storage_bucket_iam_member" "csv_creator" {
  bucket = google_storage_bucket.lunara_csv.name
  role   = "roles/storage.objectCreator"
  member = "serviceAccount:${module.lunara_functions_identity.email}"
}

# Permiso para leer archivos CSV almacenados
resource "google_storage_bucket_iam_member" "csv_viewer" {
  bucket = google_storage_bucket.lunara_csv.name
  role   = "roles/storage.objectViewer"
  member = "serviceAccount:${module.lunara_functions_identity.email}"
}
