variable "region" {
  type        = string
  description = "The GCP region to deploy the Cloud SQL instance into (e.g. us-central1)"
}

variable "instance_name" {
  type        = string
  description = "The specific name of the PostgreSQL instance"
}

variable "db_tier" {
  type        = string
  description = "The machine size / instance tier for the database (e.g., db-f1-micro for dev)"
}

variable "deletion_protect" {
  type        = bool
  description = "Prevents the database from being accidentally destroyed via terraform destroy"
}
