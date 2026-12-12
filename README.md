# Automating AWS Infrastructure Deployment Using Terraform and GitHub Actions

## Project Overview

This project demonstrates the automation of AWS infrastructure deployment using **Terraform** and **GitHub Actions**.

The infrastructure is provisioned using Terraform modules, while GitHub Actions automates Terraform formatting, initialization, validation, and execution planning whenever changes are pushed to the repository.

The project follows Infrastructure as Code (IaC) practices to make AWS infrastructure deployment consistent, repeatable, and manageable.

## Architecture

The project provisions the following AWS resources:

- **Amazon VPC:** Custom virtual private cloud.
- **Public Subnets:** Two public subnets across separate Availability Zones.
- **Internet Gateway:** Provides internet connectivity.
- **Route Table:** Routes public subnet traffic to the Internet Gateway.
- **Security Group:** Controls inbound HTTP and SSH access.
- **IAM Role and Instance Profile:** Provides an EC2 identity.
- **Amazon EC2:** Hosts the web server.
- **Nginx:** Serves a welcome webpage.

The EC2 instance runs Amazon Linux 2023 and is configured using Terraform user data to install and start Nginx automatically.

## Technologies Used

- Amazon Web Services (AWS)
- Terraform
- Git and GitHub
- GitHub Actions
- Amazon EC2
- Amazon VPC
- IAM
- Security Groups
- Nginx
- Linux

## Project Structure

```text
GUVI-Project-03/
├── .github/
│   └── workflows/
│       └── terraform.yml
├── backend/
├── evidence/
├── modules/
│   ├── compute/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── networking/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── security/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── backend.tf
├── main.tf
├── variables.tf
├── outputs.tf
├── providers.tf
├── terraform.tfvars.example
├── .gitignore
├── .terraform.lock.hcl
└── README.md
```

## Prerequisites

Before running this project, install:

- Terraform
- AWS CLI
- Git
- An AWS account with appropriate IAM permissions

Configure AWS CLI credentials locally using an AWS profile. Do not commit AWS credentials to GitHub.

## Configuration

Create a local `terraform.tfvars` file using the following example:

```hcl
allowed_ssh_cidr = "YOUR_PUBLIC_IP/32"
```

The actual `terraform.tfvars` file is excluded from Git using `.gitignore`.

## Terraform Deployment

Initialize Terraform:

```bash
terraform init
```

Format the configuration:

```bash
terraform fmt -recursive
```

Validate the configuration:

```bash
terraform validate
```

Review the execution plan:

```bash
terraform plan
```

Apply the infrastructure:

```bash
terraform apply
```

View the infrastructure outputs:

```bash
terraform output
```

## GitHub Actions CI/CD

The project includes a GitHub Actions workflow at:

`.github/workflows/terraform.yml`

The workflow automates:

1. Repository checkout.
2. AWS credential configuration.
3. Terraform setup.
4. Terraform formatting checks.
5. Terraform initialization.
6. Terraform validation.
7. Terraform execution planning.
8. GitHub Actions workflow success.

The workflow uses GitHub repository secrets for AWS credentials and SSH CIDR configuration.

**Note:** The current workflow performs validation and planning only. It does not automatically apply or destroy AWS infrastructure.

## Remote Terraform State

Terraform state is stored remotely in an Amazon S3 bucket.

The backend configuration uses:

- S3 remote state storage.
- Server-side encryption.
- S3 bucket versioning.
- S3 lockfile-based state locking.

Sensitive state files are not committed to the GitHub repository.

## Deployment Verification

The EC2 instance automatically installs and starts Nginx.

After deployment, the web application can be accessed using the public IP address of the EC2 instance:

```text
http://YOUR_EC2_PUBLIC_IP
```

Expected webpage:

**Welcome to GUVI Project 03!**

Infrastructure deployed using Terraform.

## Evidence

The `evidence/` directory contains screenshots documenting:

- Terraform initialization.
- Terraform validation.
- Terraform planning.
- Saved execution plan.
- Terraform apply.
- EC2 instance details.
- Live Nginx webpage.
- AWS infrastructure deployment.

## Security Considerations

- AWS credentials are stored securely and never committed to GitHub.
- Sensitive Terraform variable files are excluded through `.gitignore`.
- Terraform state is stored in a private S3 bucket.
- SSH access is restricted to an approved public IP address.
- HTTP access is available through port 80.

## Author

**Mahalty Mehboob Hasan**

GitHub: [Mahalty-hasan](https://github.com/Mahalty-hasan)

GUVI DevOps Project 03
