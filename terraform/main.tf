terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 4.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

# ----------------------
# GCS Bucket (Data Lake)
# ----------------------
resource "google_storage_bucket" "data_lake" {
  name          = "${var.project_id}-data-lake"
  location      = var.bucket_location
  storage_class = var.storage_class

  force_destroy = true

  lifecycle_rule {
    condition {
      age = 30
    }
    action {
      type = "Delete"
    }
  }
}

# ----------------------
# BigQuery Dataset
# ----------------------
resource "google_bigquery_dataset" "dataset" {
  dataset_id = var.dataset_id
  location   = var.bq_location
}
