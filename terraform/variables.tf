variable "project_id" {
  description = "ID do projeto GCP com faturamento ativo."
  type        = string
}

variable "region" {
  description = "Região dos recursos."
  type        = string
  default     = "southamerica-east1"
}

variable "cluster_name" {
  description = "Nome do cluster."
  type        = string
  default     = "kasten-linkding-lab"
}

variable "network_name" {
  description = "Nome da VPC."
  type        = string
  default     = "kasten-linkding-vpc"
}

variable "subnet_cidr" {
  description = "CIDR primário."
  type        = string
  default     = "10.10.0.0/20"
}

variable "pods_cidr" {
  description = "CIDR secundário de Pods."
  type        = string
  default     = "10.20.0.0/16"
}

variable "services_cidr" {
  description = "CIDR secundário de Services."
  type        = string
  default     = "10.30.0.0/20"
}

variable "node_machine_type" {
  description = "Tipo de máquina."
  type        = string
  default     = "e2-standard-4"
}

variable "node_count_per_zone" {
  description = "Quantidade de nós em cada zona listada em node_locations."
  type        = number
  default     = 1
}

variable "node_locations" {
  description = "Zonas que receberão nós; por padrão, uma única zona para reduzir custos."
  type        = list(string)
  default     = ["southamerica-east1-a"]
}

variable "bucket_name" {
  description = "Nome globalmente único do bucket GCS."
  type        = string
}
