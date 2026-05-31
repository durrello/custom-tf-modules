variable "instance_name" {
  type        = string
  description = "The name of the EC2 instance"
}

variable "instance_type" {
  type        = string
  description = "The type of the EC2 instance"
}

variable "ami_id" {
  type        = string
  description = "The AMI ID for the EC2 instance"
}

variable "iam_user_name" {
  type        = string
  description = "The name of the IAM user"
}

variable "db_name" {
  type        = string
  description = "The name of the RDS instance"
}

variable "allocated_storage" {
  type        = number
  description = "The allocated storage size in GB"
}

variable "rds_instance_class" {
  type        = string
  description = "The RDS instance class"
}

variable "db_username" {
  type        = string
  description = "The database username"
}

variable "db_password" {
  type        = string
  description = "The database password"
  sensitive   = true
}

variable "db_parameter_group_name" {
  type        = string
  description = "The database parameter group name"
}
