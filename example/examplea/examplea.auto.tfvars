# Placeholder so the example plans in CI; point at a real replication-user secret version to apply.
source_password_secret_version = "projects/pike-477416/secrets/mysql-replication/versions/latest"

# Placeholder so the example plans in CI; replace with the source server's real CA certificate to apply.
source_ca_certificate = <<-PEM
  -----BEGIN CERTIFICATE-----
  REPLACE-WITH-THE-SOURCE-SERVER-CA-CERTIFICATE
  -----END CERTIFICATE-----
PEM
