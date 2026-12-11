variable "source_password_secret_version" {
  type        = string
  description = "Secret Manager version holding the password of the replication user on the source MySQL server, e.g. projects/p/secrets/mysql-replication/versions/latest"

  validation {
    condition     = can(regex("^projects/[^/]+/secrets/[^/]+/versions/[^/]+$", var.source_password_secret_version))
    error_message = "var.source_password_secret_version must be a Secret Manager version name"
  }
}

variable "source_ca_certificate" {
  type        = string
  description = "PEM-encoded certificate of the CA that signed the source MySQL server's certificate, used to encrypt the replication connection"

  validation {
    condition     = can(regex("-----BEGIN CERTIFICATE-----", var.source_ca_certificate))
    error_message = "var.source_ca_certificate must be a PEM-encoded certificate"
  }
}
