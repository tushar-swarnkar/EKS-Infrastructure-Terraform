# EKS Infrastructure with Terraform

This repository **provisions AWS EKS (Elastic Kubernetes Service) infrastructure** using **Terraform (IaC)**. The setup automates creation of foundational AWS resources including VPC, subnets, IAM roles, EKS cluster, and associated networking.

---

## 🚀 Overview

Using Terraform, this project **defines, configures, and deploys** an Amazon EKS cluster without manual console interventions. Automated the provisioning of a fully managed AWS EKS cluster, enabling consistent, version-controlled, and environment-agnostic infrastructure deployment.

The IaC setup includes:

- **VPC and Subnet Configuration**
- **IAM Roles for EKS**
- **EKS Control Plane**
- **Worker Node Groups**
- **Security Groups and Networking Rules**

---

## 🛠️ Tech Stack

- **Terraform** — Infrastructure as Code (IaC)
- **AWS EKS (Elastic Kubernetes Service)**
- **AWS VPC / Networking**
- **AWS IAM Roles / Policies**

---

## 📦 Prerequisites

Before using this repository you must:

1. Install AWS CLI and run `aws configure`  
   (to set AWS credentials and default region)  
2. Install Terraform (v1.4+ recommended)  
3. Configure AWS account with required IAM permissions  
4. Ensure AWS credentials are setup as environment variables

---

## 🚀 Setup & Deployment

### Initialize terraform
```bash
terraform init
```

###### Review the plan
```bash
terraform plan
```

### Apply Infrastructure
```bash
terraform apply -auto-approve
```

### Clone the repository

```bash
git clone https://github.com/tushar-swarnkar/EKS-Infrastructure-Terraform.git
cd EKS-Infrastructure-Terraform
```
