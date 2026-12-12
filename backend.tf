
terraform {
  backend "s3" {
    bucket       = "guvi-project-03-terraform-state-244924579306"
    key          = "project-03/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
