terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 4.0.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

# Cloud Run Job
resource "google_cloud_run_v2_job" "email_notifier_job" {
  name     = "email-notifier-job"
  location = var.region

  template {
    template {
      containers {
        image = var.image_url

        env {
          name  = "GCP_PROJECT_ID"
          value = var.project_id
        }
        # Add other env vars as needed (e.g. from secrets)
      }
      timeout = "300s"
    }

    labels = merge(var.labels, {
      environment = var.environment
    })
  }

  labels = merge(var.labels, {
    environment = var.environment
  })
}

# Cloud Scheduler
resource "google_cloud_scheduler_job" "job_trigger" {
  name             = "email-notifier-trigger"
  description      = "Triggers the email notifier job every hour"
  schedule         = "0 * * * *"
  time_zone        = "UTC"
  attempt_deadline = "320s"

  http_target {
    http_method = "POST"
    uri         = "https://${var.region}-run.googleapis.com/apis/run.googleapis.com/v1/namespaces/${var.project_id}/jobs/${google_cloud_run_v2_job.email_notifier_job.name}:run"

    oauth_token {
      service_account_email = google_service_account.scheduler_sa.email
    }
  }
}

# Service Account for Scheduler
resource "google_service_account" "scheduler_sa" {
  account_id   = "scheduler-sa"
  display_name = "Cloud Scheduler Service Account"
}

# Grant Scheduler permission to invoke Cloud Run
resource "google_project_iam_member" "scheduler_invoker" {
  project = var.project_id
  role    = "roles/run.invoker"
  member  = "serviceAccount:${google_service_account.scheduler_sa.email}"
}

# Firestore Database
resource "google_firestore_database" "database" {
  project     = var.project_id
  name        = "(default)"
  location_id = var.region
  type        = "FIRESTORE_NATIVE"
}
