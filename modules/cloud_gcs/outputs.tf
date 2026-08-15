output "bucket_url" {
  value       = google_storage_bucket.bucket.url
  description = "The base URL link of the created bucket (gs://...)"
}

output "bucket_name" {
  value       = google_storage_bucket.bucket.name
  description = "The clear text identifier name of the bucket"
}
