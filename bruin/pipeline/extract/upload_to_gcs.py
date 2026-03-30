from google.cloud import storage
import os

BUCKET_NAME = "health-insurance-data-data-lake"
FILE_PATH = "../data/medical_insurance.csv"
DESTINATION_BLOB = "raw/medical_insurance.csv"

def upload_to_gcs():
    if not os.path.exists(FILE_PATH):
        raise FileNotFoundError(
            f"{FILE_PATH} not found. Please place dataset in /data folder."
        )
    
    client = storage.Client()
    bucket = client.bucket(BUCKET_NAME)
    blob = bucket.blob(DESTINATION_BLOB)

    blob.upload_from_filename(FILE_PATH)

    print(f"File uploaded to gs://{BUCKET_NAME}/{DESTINATION_BLOB}")

if __name__ == "__main__":
    upload_to_gcs()