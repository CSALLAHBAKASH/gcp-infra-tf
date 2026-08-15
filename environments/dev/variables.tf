variable "project_id"       { type = string }
variable "region"           { default = "us-central1" }
variable "environment"      { default = "dev" }

# NEW VARIABLES FOR CLOUD SQL
variable "db_tier"          { type = string }
variable "deletion_protect" { type = bool }

# NEW VARIABLES FOR GCS BUCKET
variable "gcs_bucket_name"   { type = string }
variable "gcs_force_destroy" { type = bool }