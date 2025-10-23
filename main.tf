# Le provider est injecté côté consumer (Terragrunt); pas de block provider ici.

resource "random_password" "app" {
  length  = 24
  special = true
  keepers = { user = var.app_user }
}

locals {
  effective_password = coalesce(var.app_password, random_password.app.result)
}

resource "google_sql_database_instance" "this" {
  name               = var.name
  database_version   = var.database_version
  region             = var.region
  deletion_protection = var.deletion_protection

  settings {
    tier              = var.tier
    disk_size         = var.disk_size
    disk_type         = var.disk_type
    availability_type = var.availability_type

    ip_configuration {
      ipv4_enabled    = var.enable_public_ip
      private_network = var.enable_private_ip ? var.private_network : null

      dynamic "authorized_networks" {
        for_each = var.enable_public_ip ? var.authorized_networks : []
        content {
          name  = authorized_networks.value.name
          value = authorized_networks.value.value
        }
      }
    }

    backup_configuration {
      enabled                        = var.backup_enabled
      start_time                     = var.backup_start_time
      point_in_time_recovery_enabled = var.pitr_enabled
    }

    maintenance_window {
      day  = var.maintenance_day
      hour = var.maintenance_hour
    }

    disk_autoresize = true
    user_labels     = var.labels
  }

  encryption_key_name = var.kms_key_name
}

resource "google_sql_database" "default" {
  name     = var.database_name
  instance = google_sql_database_instance.this.name
}

resource "google_sql_user" "app" {
  name     = var.app_user
  instance = google_sql_database_instance.this.name
  password = local.effective_password
}
