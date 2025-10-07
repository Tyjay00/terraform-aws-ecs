variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnet IDs"
  type        = list(string)
}

variable "private_subnet_ids" {
  description = "Private subnet IDs"
  type        = list(string)
}

variable "web_security_group_id" {
  description = "Web security group ID"
  type        = string
}

variable "app_port" {
  description = "Port exposed by the docker image to redirect traffic to"
  type        = number
  default     = 3000
}

variable "health_check_path" {
  description = "Path for ALB health check"
  type        = string
  default     = "/"
}

variable "grafana_admin_password" {
  description = "Admin password for Grafana"
  type        = string
  sensitive   = true
  default     = "admin123!"
}

variable "enable_metabase" {
  description = "Enable Metabase service"
  type        = bool
  default     = false
}

variable "enable_nginx" {
  description = "Enable Nginx service"
  type        = bool
  default     = false
}

variable "database_name" {
  description = "Database name for Metabase"
  type        = string
  default     = "metabase"
}

variable "database_username" {
  description = "Database username for Metabase"
  type        = string
  default     = "metabase"
}

variable "database_password" {
  description = "Database password for Metabase"
  type        = string
  sensitive   = true
  default     = "password123!"
}

variable "database_endpoint" {
  description = "Database endpoint for Metabase"
  type        = string
  default     = ""
}