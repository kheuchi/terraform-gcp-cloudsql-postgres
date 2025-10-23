output "instance_id"        { value = google_sql_database_instance.this.name }
output "connection_name"    { value = google_sql_database_instance.this.connection_name }
output "public_ip_address"  { value = try(google_sql_database_instance.this.public_ip_address,  null) }
output "private_ip_address" { value = try(google_sql_database_instance.this.private_ip_address, null) }
output "database_name"      { value = google_sql_database.default.name }
output "app_user"           { value = google_sql_user.app.name }
output "app_password"       { value = google_sql_user.app.password sensitive = true }
