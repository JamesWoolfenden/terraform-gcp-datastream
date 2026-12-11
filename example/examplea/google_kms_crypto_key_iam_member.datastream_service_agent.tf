resource "google_kms_crypto_key_iam_member" "datastream_service_agent" {
  crypto_key_id = google_kms_crypto_key.datastream.id
  role          = "roles/cloudkms.cryptoKeyEncrypterDecrypter"
  member        = "serviceAccount:${google_project_service_identity.datastream.email}"
}

# BigQuery creates the destination datasets with the dataset_template key, so its
# encryption service agent (bq-<number>@bigquery-encryption) needs the role too.
data "google_bigquery_default_service_account" "datastream" {}

# holden:ignore:HLD_GCP_210: member is the BigQuery encryption service agent
# (bq-<number>@bigquery-encryption), never a default Compute/App Engine/cloudservices SA
resource "google_kms_crypto_key_iam_member" "bigquery_service_agent" {
  crypto_key_id = google_kms_crypto_key.datastream.id
  role          = "roles/cloudkms.cryptoKeyEncrypterDecrypter"
  member        = "serviceAccount:${data.google_bigquery_default_service_account.datastream.email}"
}
