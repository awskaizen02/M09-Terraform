# Terraform Notes

## What is Terraform?
Terraform is an open-source **Infrastructure as Code (IaC)** tool created by HashiCorp.  
It lets you provision, build, change, and version cloud and on-prem resources.  
Resources are defined in human-readable configuration files that can be versioned, reused, and shared.

## What is Infrastructure as Code?
Infrastructure as Code (IaC) is the process of managing infrastructure using configuration files instead of GUIs.  
It ensures infrastructure is built, changed, and managed in a **safe, consistent, and repeatable** way.

## How does Terraform work?
Terraform interacts with cloud platforms and services via their **APIs** using **Providers**.  
Providers abstract upstream APIs and expose resources.

Supported providers include:
- AWS  
- Azure  
- Google Cloud Platform  
- Kubernetes  
- And many more...

## Install Terraform

### Windows
1. Download Terraform  
2. Extract executable to `C:\terraform`  
3. Update PATH in Environment Variables  


```
terraform --version
```
---
Terraform Resources
Resources are the core element in Terraform.
Each resource block describes infrastructure objects (VMs, networks, DNS, etc.).
Configuration files are written in HCL with .tf extensions.

Getting Started with AWS Provider

# https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html

Install AWS CLI
```
aws --version

```
---
Terraform Commands
- terraform init – Initialize directory

- terraform plan – Preview changes

- terraform apply – Deploy infrastructure

- terraform validate – Validate syntax

- terraform fmt – Format code

- terraform providers – List providers

- terraform providers mirror /<file_path> – Mirror provider configs

- terraform output – Print output variables

- terraform refresh – Sync state with real resources

- terraform show – Show created resources

- terraform destroy – Destroy infrastructure
---
