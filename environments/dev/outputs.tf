output "first_repository_path" {
  value = module.repo_one.artifact_registry_repo_name
}

output "second_repository_path" {
  value = module.repo_two.artifact_registry_repo_name
}

# NEW CONNECTION HANDLE OUTPUT
output "cloud_sql_connection_name" {
  value = module.database.connection_name
}


# NEW GCS BUCKET OUTPUTS
output "gcs_bucket_url" {
  value = module.storage_bucket.bucket_url
}

output "gcs_bucket_name" {
  value = module.storage_bucket.bucket_name
}