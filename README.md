# 💊 PharmOps – Cloud-Native Microservices Platform on AWS

**An end-to-end DevOps project demonstrating AWS infrastructure automation, CI/CD, containerization, Kubernetes orchestration, and GitOps-based deployments.**

[![AWS](https://img.shields.io/badge/AWS-Cloud-orange?logo=amazon-aws)](https://aws.amazon.com/)
[![Terraform](https://img.shields.io/badge/IaC-Terraform-purple?logo=terraform)](https://www.terraform.io/)
[![Docker](https://img.shields.io/badge/Containers-Docker-blue?logo=docker)](https://www.docker.com/)
[![Kubernetes](https://img.shields.io/badge/Orchestration-Kubernetes-blue?logo=kubernetes)](https://kubernetes.io/)
[![GitOps](https://img.shields.io/badge/GitOps-ArgoCD-orange?logo=argo)](https://argo-cd.readthedocs.io/)

---

## 📌 Project Overview

PharmOps is a cloud-native pharmaceutical management platform built using a microservices architecture and deployed on Amazon Elastic Kubernetes Service (EKS).

The project demonstrates how to provision AWS infrastructure using Terraform, containerize application services using Docker, automate CI/CD workflows using GitHub Actions, and manage Kubernetes deployments through Helm and Argo CD.

The platform consists of five application services, supported by PostgreSQL on Amazon RDS, Amazon ECR for container image storage, and AWS services for infrastructure, identity, and secrets management.

**Project Objective:** Build an automated, scalable, and maintainable cloud-native application delivery platform using modern DevOps practices.

## 🏗️ Architecture

```mermaid
flowchart TB
    Dev[Developer]
    GitHub[GitHub Application Repository]
    CI[GitHub Actions]
    Build[Build and Test]
    Scan[OWASP Dependency Scan]
    Docker[Docker Image Build]
    ECR[Amazon ECR]
    GitOps[GitOps Repository]
    Argo[Argo CD]
    EKS[Amazon EKS Cluster]

    Dev --> GitHub
    GitHub --> CI
    CI --> Build
    Build --> Scan
    Scan --> Docker
    Docker --> ECR
    CI --> GitOps
    GitOps --> Argo
    Argo --> EKS

    subgraph AWS["AWS Cloud Infrastructure"]
        VPC[VPC and Networking]
        IAM[IAM and OIDC]
        EKS
        ECR
        RDS[Amazon RDS PostgreSQL]
        SM[AWS Secrets Manager]
    end

    EKS --> RDS
    EKS --> SM
```

## 🧩 Application Microservices

| Microservice | Technology | Responsibility |
|---|---|---|
| Pharma UI | React, Nginx | Frontend application |
| API Gateway | Spring Boot | API entry point and request routing |
| Auth Service | Spring Boot | Authentication and JWT |
| Catalog Service | Spring Boot | Drug catalog and dosage management |
| Notification Service | Node.js | Notification handling |

**Database:** PostgreSQL hosted on Amazon RDS.

## 🛠️ Technology Stack

| Category | Technologies |
|---|---|
| Cloud Platform | AWS |
| Infrastructure as Code | Terraform |
| Containerization | Docker |
| Container Orchestration | Kubernetes, Amazon EKS |
| Container Registry | Amazon ECR |
| CI/CD | GitHub Actions |
| GitOps | Argo CD |
| Package Management | Helm |
| Database | PostgreSQL, Amazon RDS |
| Security | IAM, OIDC, AWS Secrets Manager, External Secrets Operator |
| Code and Dependency Scanning | OWASP Dependency-Check |
| Monitoring | Prometheus, Grafana, AlertManager |
| Build Tools | Maven, npm |
| Version Control | Git, GitHub |
| Operating System | Linux |

## ⚙️ Key DevOps Implementations

### 1. AWS Infrastructure Provisioning with Terraform

Infrastructure is provisioned using Terraform to maintain consistent and repeatable AWS environments.

- VPC networking and subnet configuration.
- Internet Gateway, NAT Gateway and route tables.
- Amazon EKS cluster and managed node groups.
- Amazon ECR repositories.
- Amazon RDS PostgreSQL.
- IAM roles and policies.
- OIDC-based workload identity.
- Remote Terraform state management.

### 2. CI/CD Automation using GitHub Actions

Automated workflows streamline application build, validation, and image publishing.

Pipeline stages include:

1. Source code checkout.
2. Maven/npm build and testing.
3. OWASP dependency vulnerability scanning.
4. Docker image creation.
5. Image publishing to Amazon ECR.
6. GitOps repository image-tag update.
7. Argo CD synchronization and Kubernetes deployment.

Reusable workflows help standardize CI/CD processes across application services.

### 3. Containerization using Docker

- Containerized Spring Boot and Node.js microservices.
- Docker image builds for application services.
- Centralized image storage using Amazon ECR.
- Versioned image tags for deployment management.

### 4. Kubernetes Deployment using Helm

- Deploys containerized services on Amazon EKS.
- Uses Helm charts for reusable application deployment configurations.
- Maintains environment-specific values.
- Uses Kubernetes Deployments, Services, ConfigMaps and other resources.
- Supports application scaling and health checks.

### 5. GitOps Continuous Delivery using Argo CD

Argo CD manages Kubernetes application deployments using the GitOps approach.

- Git repository as the desired state for Kubernetes resources.
- Automated synchronization of application configuration.
- Separate environment configurations for development, QA and production.
- Version-controlled deployment changes.
- Production deployment approval workflow.

### 6. Security and Secrets Management

- IAM roles and least-privilege-oriented access.
- GitHub Actions authentication through AWS OIDC.
- AWS Secrets Manager for sensitive application configuration.
- External Secrets Operator integration with Kubernetes.
- Dependency vulnerability scanning in CI/CD.

### 7. Monitoring and Observability

The monitoring stack provides visibility into application and Kubernetes infrastructure health.

| Tool | Purpose |
|---|---|
| Prometheus | Metrics collection |
| Grafana | Monitoring dashboards |
| AlertManager | Alert management |
| Node Exporter | Linux infrastructure metrics |
| Kube State Metrics | Kubernetes resource metrics |

## 🌍 Environment Management

The project separates deployment configuration by environment.

| Environment | Deployment Strategy |
|---|---|
| Development | Automated deployment and synchronization |
| QA | Environment-specific deployment configuration |
| Production | Approval-controlled deployment |

This approach helps maintain consistent deployment practices across environments.

## 📂 Repository Structure

The project uses two repositories to separate application/infrastructure code from Kubernetes deployment configuration.

### Application and Infrastructure Repository

[pharmops](https://github.com/patilpreet21/pharmops)

```text
pharmops/
├── pharma-devops/
│   └── terraform/
│       ├── modules/
│       └── envs/
├── services/
│   ├── pharma-ui/
│   ├── api-gateway/
│   ├── auth-service/
│   ├── catalog-service/
│   └── notification-service/
├── DEV_IMPLEMENTATION_GUIDE.md
├── PLATFORM_BOOTSTRAP.md
└── README.md
```

### Kubernetes and GitOps Repository

[pharmops-gitops](https://github.com/patilpreet21/pharmops-gitops)

```text
pharmops-gitops/
├── pharma-service/
│   ├── templates/
│   └── values.yaml
├── envs/
│   ├── dev/
│   ├── qa/
│   └── prod/
├── argocd/
├── k8s/
├── k8s-manifests/
└── db-init/
```

## 🚀 Deployment Guide

### Prerequisites

Install and configure the following tools:

- AWS CLI
- Terraform
- Docker
- kubectl
- Helm
- Git

### Step 1: Clone the Repository

```bash
git clone https://github.com/patilpreet21/pharmops.git

cd pharmops
```

### Step 2: Initialize Terraform

Navigate to the required Terraform environment:

```bash
cd pharma-devops/terraform/envs/dev

terraform init
```

### Step 3: Review Infrastructure

```bash
terraform validate

terraform plan
```

### Step 4: Provision AWS Infrastructure

```bash
terraform apply
```

After infrastructure provisioning, configure cluster access, install required Kubernetes add-ons, and configure Argo CD.

### Step 5: Configure GitOps Deployment

Clone the GitOps repository:

```bash
git clone https://github.com/patilpreet21/pharmops-gitops.git
```

Follow the deployment instructions in the project documentation to configure Argo CD and deploy application services.

**Detailed documentation:**

- [Platform Bootstrap Guide](https://github.com/patilpreet21/pharmops/blob/main/PLATFORM_BOOTSTRAP.md)
- [Development Implementation Guide](https://github.com/patilpreet21/pharmops/blob/main/DEV_IMPLEMENTATION_GUIDE.md)
- [GitOps Repository](https://github.com/patilpreet21/pharmops-gitops)

## 🎯 Key Skills Demonstrated

- AWS cloud infrastructure provisioning.
- Terraform Infrastructure as Code.
- Amazon EKS and Kubernetes administration.
- Docker containerization.
- CI/CD pipeline automation.
- GitOps-based continuous delivery.
- Helm chart management.
- AWS IAM and OIDC authentication.
- Secrets management.
- Application and infrastructure monitoring.
- Linux and deployment troubleshooting.

## 📚 Learning Outcomes

Through this project, I explored practical DevOps workflows involving cloud infrastructure automation, microservices deployment, CI/CD pipeline implementation, Kubernetes orchestration, GitOps practices, and monitoring.

The project represents hands-on learning and portfolio work, demonstrating how modern DevOps tools can be integrated into an AWS cloud-native application platform.

---

## 👨‍💻 Author

**Preet Patil**

AWS DevOps Engineer | AWS | Terraform | Docker | Kubernetes | Jenkins | GitHub Actions | GitOps

- **GitHub: [patilpreet21](https://github.com/patilpreet21)  |  LinkedIn: [Preet Patil](https://www.linkedin.com/in/preet-patil/)**

---

⭐ If you find this project useful, feel free to explore the repositories and review the implementation.
