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
  sensitive = true
  
}

variable "db_user" {
  default = ""
  description = "Database user"
  sensitive = true
  
}

variable "db_password" {
  default = ""
  description = "Database password"
  sensitive = true
}


variable "db_port" {
  default = "3306"
  description = "Database port"
  
}

variable "db_name" {
  default = "business_management_service"
  description = "Database name"
  sensitive = true
}

variable "command" {
  description = "Command to run in the job"
  type        = list(string)
  default     = ["java", "-jar", "app.jar", "--spring.profiles.active=business_management_service"]
}
