variable "application_name" {
  default = "scf-customer-service-test"
  description = "Application name"
}
variable "image_repository" {
  default = ""
  description = "Docker image repository"
}

variable "image_tag" {
  default = ""
  description = "Docker image tag"
}

variable "db_host" {
  default = ""
  description = "Database host"
  
}

variable "db_user" {
  default = ""
  description = "Database user"
  
}

variable "db_password" {
  default = ""
  description = "Database password"
}

variable "profile_name" {
  default = "default"
  description = "Profile name for the application"
}

variable "db_port" {
  default = "3306"
  description = "Database port"
  
}

variable "db_name" {
  default = "business_management_service"
  description = "Database name"
}
