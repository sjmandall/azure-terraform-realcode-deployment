# Azure Terraform Deployment – Dockerized Web Application

## Overview

This project provisions and deploys a Dockerized web application on Microsoft Azure using Terraform (Infrastructure as Code).

The infrastructure is fully automated and includes networking, security configuration, virtual machine provisioning, and application bootstrap using a custom script.

---

## Architecture

The deployment creates the following Azure resources:

* Resource Group
* Virtual Network (VNet)
* Subnet
* Network Security Group (NSG)
* Public IP Address
* Network Interface (NIC)
* Linux Virtual Machine
* VM Extension (Custom Script for Docker installation and app deployment)

Application is deployed inside a Docker container running on the Azure VM.

---

## Technologies Used

* Microsoft Azure
* Terraform
* Azure CLI
* Docker
* Linux (Ubuntu Server)
* MongoDB Atlas (external database)
* Git

---

## Project Structure

```
realcode/              # Application source code
terraform/
  ├── main.tf
  ├── vm.tf
  ├── variables.tf
  ├── output.tf
  ├── securitygroup.tf
  ├── terraform.tf
  ├── script.sh
  └── .terraform.lock.hcl
.gitignore
```

---

## Prerequisites

Before deployment, ensure the following are installed:

* Terraform
* Azure CLI
* Git
* SSH key generated locally (`ssh-keygen`)

Login to Azure:

```
az login
```

Verify subscription:

```
az account show
```

---

## Deployment Steps
```
1. Initialize Terraform:
```
```
terraform init
```

2. Preview infrastructure plan:

```
terraform plan
```

3. Apply configuration:

```
terraform apply
```

4. After deployment, retrieve public IP:

```
terraform output
```

Access the application in browser:

```
http://<public-ip>
```

---

## Security Configuration

* NSG allows:

  * Port 80 (HTTP)
  * Port 22 (SSH)
* SSH authentication uses public key
* No passwords stored in repository
* Sensitive files excluded via `.gitignore`

---

## Application Deployment

VM bootstrap process:

* Installs Docker
* Pulls Docker image
* Runs container with required environment variables
* Connects to MongoDB Atlas

---

## Cleanup

To destroy all resources and avoid charges:

```
terraform destroy
```

---

## Key Concepts Demonstrated

* Infrastructure as Code using Terraform
* Azure networking fundamentals (VNet, Subnet, NSG)
* Public IP configuration
* VM provisioning automation
* Docker container deployment
* Cloud-based database integration
* Secure SSH authentication
* Resource lifecycle management

---

## Notes

* VM deployed in a region with available free-tier eligible size.
* Terraform lock file ensures provider version consistency.
* MongoDB credentials are not stored in repository.

---


