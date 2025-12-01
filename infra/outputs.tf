output "job_name" {
  description = "The name of the Cloud Run Job"
  value       = google_cloud_run_v2_job.email_notifier_job.name
}

output "scheduler_job_name" {
  description = "The name of the Cloud Scheduler Job"
  value       = google_cloud_scheduler_job.job_trigger.name
}

output "firestore_database_name" {
  description = "The name of the Firestore Database"
  value       = google_firestore_database.database.name
}
