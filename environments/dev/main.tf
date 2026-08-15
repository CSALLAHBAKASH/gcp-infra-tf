# 1. GCP Provider Configuration
provider "google" {
  project = var.project_id
  region  = var.region
}

# 2. Deploy your registries using the shared module
module "repo_one" {
  source          = "../../modules/artifact_registry"
  region          = var.region
  repository_name = "${var.environment}-repo-1"
}

module "repo_two" {
  source          = "../../modules/artifact_registry"
  region          = var.region
  repository_name = "${var.environment}-repo-2"
}

# 3. NEW: Deploy your PostgreSQL Database using the shared database module
module "database" {
  source           = "../../modules/cloud_sql"
  region           = var.region
  instance_name    = "${var.environment}-postgres-db"
  db_tier          = var.db_tier
  deletion_protect = var.deletion_protect
}


# NEW: Deploy your GCS Bucket using the shared storage module
module "storage_bucket" {
  source        = "../../modules/cloud_gcs"
  bucket_name   = var.gcs_bucket_name
  location      = var.region
  storage_class = "STANDARD"
  force_destroy = var.gcs_force_destroy
}