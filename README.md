# health-insurance-data

## Step 1 — Setup Google Cloud Resources with Terraform

This step creates the necessary cloud infrastructure for the project, including:

- A Google Cloud Storage (GCS) bucket for the raw dataset
- A BigQuery dataset for storing tables

### Prerequisites

1. A Google Cloud Platform (GCP) project
2. [Terraform](https://developer.hashicorp.com/terraform/downloads) installed
3. `gcloud` CLI installed and authenticated:
```bash
gcloud auth application-default login