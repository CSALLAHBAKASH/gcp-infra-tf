resource "google_sql_database_instance" "postgres" {
  name             = var.instance_name
  region           = var.region
  database_version = "POSTGRES_15"
  
  settings {
    tier = var.db_tier
  }

  # This flag uses the variable so it can be false in Dev but true in QA/Prod
  deletion_protection = var.deletion_protect
}
