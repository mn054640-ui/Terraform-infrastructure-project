# AWS Infrastructure Provisioning with Terraform

## Project Overview
Automated AWS infrastructure provisioning using Terraform (Infrastructure as Code). This project creates a secure and scalable AWS environment with reusable modules for Dev and Staging environments.

## Technologies Used
- Terraform
- AWS (VPC, EC2, ALB, Security Groups)
- Internet Gateway & NAT Gateway
- Amazon Linux 2023
- Nginx
- Git & GitHub

## Infrastructure Architecture
- VPC with CIDR `10.0.0.0/16`
- 2 Public and 2 Private Subnets across 2 Availability Zones
- Internet Gateway and NAT Gateway
- Application Load Balancer
- 2 EC2 instances in private subnets
- Security Groups and Route Tables
- Nginx web server deployment

## Project Structure
```text
terraform-infra-project/
├── main.tf
├── providers.tf
├── variables.tf
├── outputs.tf
├── dev.tfvars
├── staging.tfvars
├── modules/
│   ├── network/
│   ├── security/
│   ├── compute/
│   └── alb/
└── screenshots/
```

## Terraform Commands

```bash
terraform init
terraform fmt -recursive
terraform validate

terraform workspace new dev
terraform plan -var-file="dev.tfvars"
terraform apply -var-file="dev.tfvars"

terraform workspace new staging
terraform plan -var-file="staging.tfvars"
terraform apply -var-file="staging.tfvars"

terraform workspace list
terraform state list
terraform output
terraform output -raw alb_dns_name
```
<img width="1536" height="1024" alt="image1" src="https://github.com/user-attachments/assets/60368eb4-3f32-4de8-afa5-a73834a41c18" />

## Cleanup

Destroy resources after testing to avoid unnecessary AWS charges.

```bash
terraform workspace select dev
terraform destroy -var-file="dev.tfvars"

terraform workspace select staging
terraform destroy -var-file="staging.tfvars"
```

## Expected Outcome
- Automated AWS infrastructure provisioning
- Reusable Terraform modules
- Dev and Staging environment management
- Secure public and private network architecture
- EC2 deployment with Nginx
- Application load balancing using ALB

## Author

**Nadeem Hussain**  
DevOps & Cloud Engineer

- GitHub: https://github.com/mn054640-ui
- LinkedIn: https://www.linkedin.com/in/nadeem-hussain-5b694a219/
