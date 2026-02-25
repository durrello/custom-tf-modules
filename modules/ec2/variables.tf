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
