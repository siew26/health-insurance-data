variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "region" {
  description = "GCP region"
  type        = string
  default     = "us-central1"
}

variable "bucket_location" {
  description = "GCS bucket location"
  type        = string
  default     = "US"
}

variable "storage_class" {
  description = "GCS storage class"
  type        = string
  default     = "STANDARD"
}

variable "dataset_id" {
  description = "BigQuery dataset ID"
  type        = string
  default     = "insurance_dataset"
}

variable "bq_location" {
  description = "BigQuery location"
  type        = string
  default     = "US"
}