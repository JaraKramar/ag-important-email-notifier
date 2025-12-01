variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "region" {
  description = "GCP Region"
  type        = string
  default     = "us-central1"
}

variable "image_url" {
  description = "Container image URL"
  type        = string
}

variable "environment" {
  description = "Environment name (e.g. dev, prod)"
  type        = string
  default     = "dev"
}

variable "labels" {
  description = "Base labels to apply to resources"
  type        = map(string)
  default = {
    managed_by = "terraform"
    app        = "email-notifier"
  }
}
