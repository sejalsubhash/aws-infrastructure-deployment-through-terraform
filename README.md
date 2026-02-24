# 📌 AWS Infrastructure Deployment using Terraform

## 📖 Project Overview

This project demonstrates Infrastructure as Code (IaC) using **Terraform** to provision AWS infrastructure in the `us-east-2` region.

The infrastructure is modular, reusable, and follows best DevOps practices.


---
## 🏗️ Infrastructure Architecture Diagram

```mermaid
%%{init: {'flowchart': {'curve': 'linear'}}}%%
flowchart TB

    Internet["🌍 Internet"]
    IGW["🛡️ Internet Gateway"]

    subgraph VPC["🗂️ VPC (10.0.0.0/16)"]

        subgraph PublicSubnet["🌐 Public Subnet (10.0.1.0/24)"]
            RT_Public["📑 Public Route Table"]
            SG_Public["🔐 Security Group\nSSH (22) Allowed"]
            EC2_Public["🖥️ EC2 Instance (Public)"]
        end

        subgraph PrivateSubnet["🔒 Private Subnet (10.0.2.0/24)"]
            RT_Private["📑 Private Route Table"]
            EC2_Private["🖥️ EC2 Instance (Private)"]
        end

    end

    Internet --- IGW
    IGW --- VPC
    RT_Public --- IGW
    EC2_Public --- SG_Public
```

## 🏗️ Infrastructure Components

This Terraform project provisions:

* ✅ AWS Provider configuration
* ✅ VPC
* ✅ Public Subnet
* ✅ Internet Gateway
* ✅ Route Table
* ✅ Security Group
* ✅ EC2 Instance
* ✅ SSH Key Pair

---

## 📂 Project Structure

```
Project/
│
├── main.tf                # Main infrastructure resources
├── variables.tf           # Input variables
├── outputs.tf             # Output values
├── terraform.tf           # Provider configuration
├── .terraform.lock.hcl    # Provider version lock file
└── README.md              # Project documentation
```

---

## ⚙️ Prerequisites

Before running this project, ensure:

* AWS Account
* IAM user with programmatic access
* AWS CLI configured
* Terraform installed
* Git installed

---

## 🔐 Configure AWS Credentials

Run:

```bash
aws configure
```

Enter:

* AWS Access Key
* AWS Secret Key
* Region: `us-east-2`
* Output format: `json`

---

## 🚀 How to Deploy Infrastructure

### 1️⃣ Initialize Terraform

```bash
terraform init
```

### 2️⃣ Validate Configuration

```bash
terraform validate
```

### 3️⃣ Preview Infrastructure

```bash
terraform plan
```

### 4️⃣ Apply Configuration

```bash
terraform apply
```

Type `yes` when prompted.

---

## 📤 Outputs

After successful deployment, Terraform outputs:

* EC2 Public IP
* Instance ID
* VPC ID

---

## 🧹 Destroy Infrastructure

To delete all created resources:

```bash
terraform destroy
```

---

## 🔒 Best Practices Followed

* `.terraform/` directory excluded from Git
* `terraform.tfstate` excluded from Git
* Sensitive files ignored using `.gitignore`
* Provider version locked using `.terraform.lock.hcl`

---

## 🛠️ Technologies Used

* Terraform
* AWS EC2
* AWS VPC
* Git & GitHub

---

## 📌 Author

**Sejal Pawar**
AWS & DevOps Enthusiast

---

# ⭐ If you like this project, give it a star on GitHub!


