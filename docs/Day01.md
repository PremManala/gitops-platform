Day 01 - AWS & Terraform Foundation
Date: 03-Dec-2026

Project
Enterprise GitOps Platform on AWS EKS

Objective
Set up the foundational infrastructure and tools required to build a production-grade GitOps platform using:

AWS
Terraform
GitHub
Kubernetes
ArgoCD
GitHub Actions
Prometheus
Grafana
Environment Setup
AWS
Completed
AWS Account Created
IAM User Created: DevOps-Admin
AWS CLI Configured
Authentication Verified
Command:

aws sts get-caller-identity
Output:

{
"Account": "559401928651",
"Arn": "arn:aws:iam::559401928651:user/DevOps-Admin"
}
Local Tools Verified
Tool	Status
AWS CLI	✅
Terraform	✅
kubectl	✅
Helm	✅
Git	✅
IntelliJ IDEA	✅
GitHub Repository Setup
Created repositories:

gitops-platform
sample-app
k8s-manifests
Purpose:

gitops-platform
Stores:

Terraform Code
Infrastructure Modules
Architecture Diagrams
Project Documentation
sample-app
Stores:

Application Source Code
Dockerfile
GitHub Actions
k8s-manifests
Stores:

Deployment Manifests
Service Definitions
ArgoCD Configuration
Kubernetes YAML Files
Project Structure
Created:

gitops-platform
│
├── diagrams
├── docs
├── monitoring
├── screenshots
│
├── terraform
│   ├── environments
│   │   └── dev
│   │
│   └── modules
│       ├── eks
│       ├── iam
│       └── vpc
│
└── README.md
Terraform Fundamentals
Provider
Provider allows Terraform to communicate with a platform.

Example:

provider "aws" {
region = var.aws_region
}
Layman Example:

Terraform = Delivery App

Provider = Swiggy / Zomato

AWS = Restaurant

Without a provider, Terraform has no way to communicate with AWS.

Resource
Resource represents an actual infrastructure component.

Example:

resource "aws_s3_bucket" "terraform_test"
Layman Example:

Builder = Provider

House = Resource

Terraform Resource examples:

S3 Bucket
EC2 Instance
VPC
EKS Cluster
Variables
Variables make code reusable.

Example:

variable "aws_region" {
type = string
}
Value:

aws_region = "ap-south-1"
Layman Example:

Pizza Recipe = Terraform Code

Pizza Size = Variable

The recipe stays the same.

Only the value changes.

Outputs
Outputs display important information after deployment.

Example:

output "bucket_name" {
value = aws_s3_bucket.terraform_test.bucket
}
Output:

bucket_name = prem-gitops-platform-559401928651
Layman Example:

You order food.

Delivery App shows:

Order delivered to Flat 302
Terraform outputs work similarly.

State File
File:

terraform.tfstate
Purpose:

Stores details of infrastructure created by Terraform.

Example:

Bucket Name
ARN
Region
Tags
Layman Example:

A builder maintains a notebook containing every detail of a house.

Terraform's notebook is:

terraform.tfstate
Commands Used:

terraform show
terraform state list
Lock File
File:

.terraform.lock.hcl
Purpose:

Locks provider versions.

Example:

AWS Provider 5.100.0
Layman Example:

A project team agrees to use:

Java 17
Nobody upgrades randomly.

The lock file ensures consistency across systems.

Infrastructure as Code (IaC)
Infrastructure managed through code rather than manual console actions.

Example:

Instead of:

AWS Console
→ Create S3 Bucket
→ Enter Name
→ Save
Use:

resource "aws_s3_bucket" "terraform_test" {
bucket = "prem-gitops-platform-559401928651"
}
Layman Example:

Manual building = Telling a builder each step every time

IaC = Giving the builder a blueprint

The same result can be reproduced repeatedly.

First Terraform Deployment
Created S3 Bucket using Terraform.

Resource:

resource "aws_s3_bucket" "terraform_test" {
bucket = "prem-gitops-platform-559401928651"

tags = {
Name        = "terraform-test"
Environment = "dev"
Project     = "gitops-platform"
}
}
Commands Executed:

terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
Deployment Result:

Apply complete! Resources: 1 added.
Output:

bucket_name = prem-gitops-platform-559401928651
Git Best Practices
Created:

.gitignore
Ignored:

.terraform/
*.tfstate
*.tfstate.*
*.tfvars
.idea/
Issue Faced: ```text GitHub rejectedpush


Reason:

*erraform provider executable excee*ed GitHub size limit.

Resolution:*
- Added .terraform to*.gitignore
- Removed provider bina*ies from Git tracking
  -*Recommitted clean repository
- Suc*essfully pushed*code

---

# Resource Cleanup*
Deleted test infrastructure.

Com*and:

```bash
terraform destroy
``*

Result:

```text
Destroy complet*! Resources: 1 destroyed.
Ver*fication:

aws s3 ls
*esult:

No buckets found
`*`

---

# Key Commands Learned

``*bash
aws configure

aws sts get-ca*ler-identity

terraform init

terr*form fmt

terraform validate

terr*form plan

terraform apply

terraf*rm destroy

terraform show

terraf*rm state list
Outcome
## SuccessfullyCompleted

✅ AWS Account Setup

✅ *AM Configuration

✅ GitHub Reposit*ry Setup

✅ Terraform Installation*& Configuration

✅ First Infrastru*ture Deployment

✅ Terraform State*Understanding

✅ Git Best Practice*

✅ Infrastructure Cleanup