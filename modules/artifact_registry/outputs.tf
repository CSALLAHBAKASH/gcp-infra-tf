output "artifact_registry_repo_name" {
  value       = google_artifact_registry_repository.repo.name
  description = "The fully qualified path identifier of your new repository"
}
