
# Project networking module
module "networking" {
  source = "./modules/networking"

  project_name        = var.project_name
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidrs = var.public_subnet_cidrs
}

# Use a fixed Amazon Linux 2023 AMI
locals {
  amazon_linux_ami_id = "ami-09f73a8d63469b6a8"
}

# Security Module
module "security" {
  source = "./modules/security"

  project_name     = var.project_name
  vpc_id           = module.networking.vpc_id
  allowed_ssh_cidr = var.allowed_ssh_cidr
}

# Compute Module
module "compute" {
  source = "./modules/compute"

  project_name          = var.project_name
  ami_id                = local.amazon_linux_ami_id
  instance_type         = var.instance_type
  subnet_id             = module.networking.public_subnet_ids[0]
  security_group_id     = module.security.security_group_id
  instance_profile_name = module.security.instance_profile_name
}
