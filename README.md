# AWS Infrastructure Automation Using Terraform

## Overview

This project demonstrates how to automate AWS infrastructure provisioning using Terraform. Instead of manually creating resources through the AWS Management Console, the infrastructure is defined and managed using Infrastructure as Code (IaC).

I developed this project to gain hands-on experience with Terraform, AWS networking, cloud infrastructure provisioning, and security configurations.

## Technologies Used

- Terraform
- Amazon Web Services (AWS)
- Amazon EC2
- Amazon VPC
- Amazon S3
- Nginx
- AWS CLI
- Git and GitHub

## Architecture

```text
                 Terraform
                     |
                    AWS
                     |
              VPC (10.0.0.0/16)
                     |
        +------------+------------+
        |                         |
   Public Subnet            Private Subnet
   10.0.1.0/24              10.0.2.0/24
        |
   EC2 Instance
   Nginx Web Server
        |
   Internet Gateway

   S3 Bucket (Private Storage)
```

## Project Structure

```text
aws-terraform-infrastructure/
├── providers.tf
├── vpc.tf
├── networking.tf
├── security.tf
├── ec2.tf
├── s3.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars.example
├── .gitignore
└── README.md
```

## Features

- Automated AWS infrastructure provisioning using Terraform.
- Custom VPC with public and private subnets.
- Internet gateway and route table configuration.
- Security group configuration with restricted inbound access.
- Automated Ubuntu EC2 instance provisioning.
- Nginx installation using EC2 user data.
- S3 bucket provisioning with public access blocked.
- Terraform variables and outputs for flexible configuration.
- Organized Terraform configuration files.
- Local Terraform state management.

## Getting Started

### Prerequisites

- Terraform
- AWS CLI
- AWS account
- Configured AWS credentials
- Git

### Installation

Clone the repository:

```bash
git clone https://github.com/YOUR_USERNAME/aws-terraform-infrastructure.git
cd aws-terraform-infrastructure
```

Create a `terraform.tfvars` file and configure the required variables:

```hcl
aws_region    = "ap-south-1"
instance_type = "t3.micro"
bucket_name   = "your_unique_bucket_name"
allowed_cidr  = "your_public_IP/32"
```

Initialize and deploy the infrastructure:

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

After deployment, access the Nginx web server using the EC2 public IP address displayed in the Terraform outputs.

## Security Considerations

- Inbound HTTP traffic is restricted to an authorized IP address.
- S3 public access is blocked.
- EC2 Instance Metadata Service Version 2 (IMDSv2) is enforced.
- AWS credentials and sensitive Terraform files are excluded from version control.
- Terraform state files are stored locally and are not committed to GitHub.

## What I Learned

Through this project, I gained practical experience in:

- Infrastructure as Code using Terraform.
- Configuring Terraform providers, resources, variables and outputs.
- Understanding Terraform resource dependencies.
- AWS VPC and subnet configuration.
- Cloud networking and internet gateway configuration.
- AWS security group management.
- Automated EC2 instance provisioning.
- S3 bucket configuration.
- Organizing Terraform configurations into separate files.
- Managing the infrastructure lifecycle.

## Cleanup

To remove the provisioned infrastructure and avoid unnecessary AWS charges:

```bash
terraform destroy
```
