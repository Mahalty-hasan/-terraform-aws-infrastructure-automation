
variable "project_name" {
  description = "Name of the Terraform project"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where security group will be created"
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "IP address range allowed to access SSH"
  type        = string
}
