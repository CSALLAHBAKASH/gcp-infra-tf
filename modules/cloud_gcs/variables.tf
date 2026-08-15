variable "bucket_name" {
  type        = string
  description = "The globally unique name of the storage bucket"
}

variable "location" {
  type        = string
  description = "The GCP region or multi-region space to host the data (e.g., US or US-CENTRAL1)"
  default     = "US-CENTRAL1"
}

variable "storage_class" {
  type        = string
  description = "The storage tier structure (e.g., STANDARD, NEARLINE, COLDLINE)"
  default     = "STANDARD"
}

variable "force_destroy" {
  type        = bool
  description = "If true, deleting the bucket via Terraform will also wipe all files inside it"
  default     = false
}
