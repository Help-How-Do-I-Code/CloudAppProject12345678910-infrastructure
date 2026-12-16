
variable "aws_region" {
  default = "us-east-1"
}

variable "instance_type" {
  default = "t3.micro"
}

variable "db_name" {
  default = "deskflow"
}

variable "db_username" {
  default = "deskflowadmin"
}

variable "db_password" {
  description = "Database password"
  type        = string
  sensitive   = true
}
