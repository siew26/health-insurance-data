from google.cloud import bigquery

DATASET = "med_insurance_dataset"
TABLE = "raw_med_insurance"
URI = "gs://health-insurance-data-data-lake/raw/medical_insurance.csv"

def load_to_bq():
    client = bigquery.Client()

    table_id = f"{client.project}.{DATASET}.{TABLE}"

    job_config = bigquery.LoadJobConfig(
        source_format=bigquery.SourceFormat.CSV,
        skip_leading_rows=1,
        autodetect=True,
        write_disposition="WRITE_TRUNCATE"
    )

    load_job = client.load_table_from_uri(
        URI,
        table_id,
        job_config=job_config
    )

    print("⏳ Loading data into BigQuery...")
    load_job.result()  # wait for completion

    # ✅ Step 4: Confirm success
    table = client.get_table(table_id)
    print(f"✅ Loaded {table.num_rows} rows into {table_id}")

if __name__ == "__main__":
    load_to_bq()