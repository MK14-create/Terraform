Project Overview
This project uses Terraform to provision AWS infrastructure in the Oregon region (us-west-2).

The Terraform configuration creates an Amazon EC2 instance along with the required networking and security components. Infrastructure is managed as code, enabling consistent and repeatable deployments.

Resources Created
AWS EC2 Instance
AWS Security Group
AWS Key Pair (for SSH access)
Associated networking configuration
Region
The infrastructure is deployed in:

Region: us-west-2 (Oregon)
Availability Zone: us-west-2a

**Security Group Configuration**
A security group is created using Terraform to control inbound and outbound traffic to the EC2 instance.

Inbound Rules
Protocol	Port	Source
TCP	22	0.0.0.0/0 (SSH Access)
Outbound Rules
Protocol	Port	Destination
All	All	0.0.0.0/0

Prerequisites:
AWS Account
AWS CLI Configured
Terraform Installed
Valid AWS Credentials
Deployment Steps

Initialize Terraform:
In command prompt follow below commands;
1) terraform init
2) terraform validate
3) terraform plan
4) terraform apply

Destroy infrastructure:
terraform destroy

Notes:
Infrastructure is managed using Terraform IaC (Infrastructure as Code).
Security Group rules can be modified according to project requirements.
Avoid committing sensitive files such as .pem, .tfstate, and .tfvars to GitHub.


```markdown
## Architecture

Terraform
   │
   ▼
AWS VPC
   │
   ▼
Security Group
   │
   ▼
EC2 Instance (us-west-2a)
