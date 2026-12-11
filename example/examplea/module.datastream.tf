# holden:ignore:HLD_TF_026 — examples intentionally use ../../ to reference the local module root
# holden:ignore:HLD_TF_065: for expansion
module "datastream" {
  source           = "../../"
  stream_id        = "example-stream"
  location         = "europe-west2"
  network          = google_compute_network.datastream.id
  peering_subnet   = "10.80.0.0/29"
  source_databases = { example = [] }
  kms_key_name     = google_kms_crypto_key.datastream.id

  # The source MySQL server and the network it lives on are assumed to exist out
  # of band: this example creates only the peering VPC, which has no subnets.
  # 10.90.0.10 is illustrative; point it at a host reachable over the peering and
  # allow 10.80.0.0/29 through the source's firewall on its MySQL port.
  source_mysql = {
    hostname                       = "10.90.0.10"
    username                       = "datastream"
    secret_manager_stored_password = var.source_password_secret_version

    ssl = {
      ca_certificate = var.source_ca_certificate
    }
  }

  depends_on = [time_sleep.iam_propagation]
}
