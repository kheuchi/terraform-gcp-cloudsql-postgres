variable "project_id"        { description = "ID du projet GCP"                 type = string }
variable "name" {
  description = "Nom de l'instance (lowercase, <=63)"
  type        = string
  validation {
    condition     = length(var.name) <= 63 && can(regex("^[a-z]([a-z0-9-]*[a-z0-9])?$", var.name))
    error_message = "`name` doit être [a-z0-9-], commencer par une lettre, <=63 chars."
  }
}
variable "region"            { description = "Région GCP (europe-west1, ...)"   type = string }
variable "database_version"  {
  description = "Version Postgres (POSTGRES_14/15/16)"
  type        = string
  default     = "POSTGRES_16"
  validation {
    condition     = contains(["POSTGRES_14","POSTGRES_15","POSTGRES_16"], var.database_version)
    error_message = "Version Postgres non supportée."
  }
}
variable "tier"              { description = "Type machine (ex: db-custom-2-7680)" type = string }
variable "disk_size"         { description = "Taille disque (Go)"               type = number default = 20 }
variable "disk_type" {
  description = "PD_SSD ou PD_HDD"
  type        = string
  default     = "PD_SSD"
  validation {
    condition     = contains(["PD_SSD","PD_HDD"], var.disk_type)
    error_message = "disk_type doit être PD_SSD ou PD_HDD."
  }
}
variable "availability_type" {
  description = "ZONAL ou REGIONAL (HA)"
  type        = string
  default     = "ZONAL"
  validation {
    condition     = contains(["ZONAL","REGIONAL"], var.availability_type)
    error_message = "availability_type doit être ZONAL ou REGIONAL."
  }
}
variable "enable_public_ip"   { description = "Active IP publique"              type = bool   default = false }
variable "authorized_networks"{
  description = "ACL IP publiques si enable_public_ip=true"
  type        = list(object({ name = string, value = string }))
  default     = []
}
variable "enable_private_ip"  { description = "Active IP privée"                type = bool   default = true }
variable "private_network"    { description = "Self link VPC pour IP privée"    type = string default = null }
variable "database_name"      { description = "Nom de la base par défaut"       type = string default = "app" }
variable "app_user"           { description = "Utilisateur applicatif"          type = string default = "app_user" }
variable "app_password"       { description = "Mot de passe (null => généré)"   type = string default = null sensitive = true }
variable "backup_enabled"     { description = "Backups automatiques"            type = bool   default = true }
variable "backup_start_time"  { description = "Heure backup HH:MM (UTC)"        type = string default = "02:00" }
variable "pitr_enabled"       { description = "Point-In-Time Recovery"          type = bool   default = true }
variable "maintenance_day"    { description = "Jour maintenance 1..7"           type = number default = 2 }
variable "maintenance_hour"   { description = "Heure maintenance (UTC)"         type = number default = 3 }
variable "labels"             { description = "Labels GCP"                      type = map(string) default = {} }
variable "kms_key_name"       { description = "CMEK KMS (optionnel)"            type = string default = null }
variable "deletion_protection"{ description = "Protection suppression"          type = bool   default = true }
