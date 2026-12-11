# IAM grants return before they propagate. The source connection profile reads
# the password secret and the stream checks CMEK access as soon as they are
# created, so wait for the grants to take effect before creating them.
resource "time_sleep" "iam_propagation" {
  create_duration = "60s"

  depends_on = [
    google_kms_crypto_key_iam_member.datastream_service_agent,
    google_kms_crypto_key_iam_member.bigquery_service_agent,
    google_secret_manager_secret_iam_member.datastream_service_agent,
  ]
}
