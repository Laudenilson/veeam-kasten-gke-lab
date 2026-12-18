output "cluster_name" {
  value       = google_container_cluster.primary.name
  description = "Nome do cluster GKE."
}

output "cluster_location" {
  value       = google_container_cluster.primary.location
  description = "Região do cluster GKE."
}

output "get_credentials_command" {
  value       = "gcloud container clusters get-credentials ${google_container_cluster.primary.name} --region ${google_container_cluster.primary.location} --project ${var.project_id}"
  description = "Comando para configurar o kubectl."
}

output "kasten_export_bucket" {
  value       = google_storage_bucket.kasten_exports.name
  description = "Bucket privado para exportações Kasten."
}
