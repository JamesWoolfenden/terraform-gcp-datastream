resource "google_kms_crypto_key" "datastream" {
  name                       = "datastream-key"
  key_ring                   = google_kms_key_ring.datastream.id
  rotation_period            = "2592000s"
  destroy_scheduled_duration = "2592000s"

  lifecycle {
    prevent_destroy = true
  }
}
