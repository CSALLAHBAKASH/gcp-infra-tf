resource "google_storage_bucket" "bucket" {
  name          = var.bucket_name
  location      = var.location
  storage_class = var.storage_class
  
  # Protects your real production files from being lost accidentally
  force_destroy = var.force_destroy

  # Ensures uniform bucket-level IAM policies for clean access management
  uniform_bucket_level_access = true

  # Prevents exposing raw files directly to the public internet by accident
  public_access_prevention = "enforced"
}
