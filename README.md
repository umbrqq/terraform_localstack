# AWS Infrastructure Lab (LocalStack & Terraform)

This project demonstrates IaC principles by simulating AWS services locally.

### **Tech Stack**
* Terraform
* LocalStack (Local AWS cloud emulator with S3 and IAM)
* Docker Compose (For the lab environment)

### **Usage**
1. Start LocalStack:
   `docker compose up -d`
2. Initialize Terraform:
   `terraform init`
3. Apply Configuration:
   `terraform apply`

### **What's included**
* S3 Bucket for stateful data.
* IAM User with scoped S3 access policy.
* Localized AWS provider configuration.
