output "connection_name" {
  value       = google_sql_database_instance.postgres.connection_name
  description = "The connection handle for the PostgreSQL instance needed by application engines"
}
