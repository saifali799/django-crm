<p align="right">
<a href="https://github.com/saifali799/django-crm/blob/main/README.md">English</a> |
<a href="#-infrastructure-as-code">Infrastructure</a> |
<a href="#-deployment-pipeline">CI/CD Pipeline</a> |
<a href="#-hardening--best-practices">Security</a>
</p>

---

# Multi-Environment AWS ECS Fargate Infrastructure & GitOps Pipeline

## Production-Grade DevOps Architecture for the Django-CRM Platform

This repository contains the enterprise-grade **Infrastructure-as-Code (IaC)** and **automated GitOps delivery pipelines** used to containerize, secure, and deploy the Django CRM application onto **Amazon Web Services (AWS)**. 

Rather than focusing on application-level features, this documentation showcases the cloud-native platform engineering, automated scalability, secure private networking, and cost-control systems implemented for this deployment.

[<img src="https://github.com/DjangoCRM/django-crm/raw/main/docs/pics/deals_screenshot.png" alt="Screenshot Django-CRM" align="center" style="float: center"/>](https://github.com/DjangoCRM/django-crm/raw/main/docs/pics/deals_screenshot.png)

**Deployment Status:** Production-Ready / Fully Automated
Managed via Terraform and deployed dynamically using GitHub Actions.

---

## Why This DevOps Architecture?

This design decouples the Django CRM application logic from the underlying infrastructure, turning it into a highly available microservice that runs on serverless compute.

### For Cloud and Infrastructure Teams
* **Zero Host Management:** Powered by serverless ECS Fargate—no EC2 operating systems to patch or manage.
* **Declarative Infrastructure:** 100% of the networking, compute, security, and registry layers are versioned in Terraform.
* **Automated Cost Control:** Designed for rapid creation and destruction of environments to eliminate idle cloud costs.
---

## 🛠️ Platform Engineering Stack

| Layer | Technology | Implementation Details |
| :--- | :--- | :--- |
| **Infrastructure-as-Code** | <img src="https://github.com/DjangoCRM/django-crm/raw/main/docs/site/icons/django-logo.svg" alt="Terraform" width="20" height="20" style="vertical-align: middle"> Terraform | Declarative definition of all VPCs, subnets, ECS Tasks, and Security Groups. |
| **Container Engine** | <img src="https://github.com/DjangoCRM/django-crm/raw/main/docs/site/icons/python-logo.svg" alt="Docker" width="20" height="20" style="vertical-align: middle"> Docker | Multi-stage Docker builds to package the web runtime into lightweight images. |
| **Cloud Provider** | Amazon Web Services (AWS) | High-availability hosting within isolated Virtual Private Clouds (VPC). |
| **Automation & GitOps** | GitHub Actions | Automated linting, image building, registry pushing, and service redeployment. |

---

## ☁️ Network & Compute Topology

The infrastructure isolates running workloads from the public internet using private network boundaries:
┌──────────────────────────────────────────────┐
              │                 AWS Cloud                    │
              │  ┌────────────────────────────────────────┐  │
              │  │                  VPC                   │  │
              │  │  ┌──────────────────────────────────┐  │  │
              │  │  │           ECS Cluster            │  │  │
[ Developer ]     │  │  │  ┌────────────────────────────┐  │  │  │
│            │  │  │  │        ECS Service         │  │  │  │
▼            │  │  │  │  ┌──────────────────────┐  │  │  │  │
GitHub Push ─────┼──┼──┼──┼─►│     Fargate Task     │  │  │  │  │
(CI/CD Workflow)  │  │  │  │  │ (Django Application) │  │  │  │  │
│  │  │  │  └──────────┬───────────┘  │  │  │  │
│  │  │  └─────────────┼──────────────┘  │  │  │
│  │  └────────────────┼─────────────────┘  │  │
│  │                   ▼                    │  │
│  │         ┌───────────────────┐          │  │
│  │         │   PostgreSQL/DB   │          │  │
│  │         └───────────────────┘          │  │
│  └────────────────────────────────────────┘  │
└──────────────────────────────────────────────
* **Security Group Rules:** Restricts incoming traffic, only mapping explicitly permitted application ports.
* **Serverless Execution:** Containers run dynamically with auto-scaling compute configurations on AWS Fargate.
* **AWS ECR (Elastic Container Registry):** Serves as the secure private ledger hosting immutable Docker image tags
---

## 🔄 Automated Deployment Pipeline (CI/CD)

The GitOps workflow triggers automatically on code delivery to standardise the release path and prevent manual configuration drift.
[ Code Push ] ──► [ Lint & Unit Tests ] ──► [ Docker Build & Tag ] ──► [ Push to Amazon ECR ] ──► [ ECS Task Redeploy ]


### 1. Build and Package
The pipeline validates the application configurations, pulls security patches, and builds a production-optimized container image to guarantee environment consistency.

### 2. Registry Verification
The compiled container is tagged with the unique GitHub commit SHA and safely pushed to the private **Amazon ECR** repository.

### 3. Progressive Deployment
The pipeline updates the active **AWS ECS Task Definition**, triggering Fargate to spin up the updated container, run startup database migrations, and seamlessly redirect traffic without causing downtime

Markdown
---

## ⚙️ DevOps Operations & Runbooks

### 🚀 Provisioning the Staging/Production Environment
To stand up the complete AWS virtual network, registry, security groups, and Fargate task compute:

```bash
cd terraform/
terraform init
terraform plan
terraform apply -auto-ap


Infrastructure Lifecycle & Cost Control
To prevent idle cloud compute fees during testing intervals, this architecture is built for rapid deployment and absolute teardowns:

Bash
terraform destroy -auto-approve


💡 DevOps Metric: By utilizing completely serverless resources, this platform transitions from zero footprint to a fully operational, live cloud application in under 5 minutes—and tears down just as fast to maintain zero billing overhead when offline.

🛡️ Hardening & Best Practices
Immutable Containers: Updates are deployed by replacing running tasks rather than configuring containers in-place.

Environment Separation: Run-time variables and database configurations are injected securely via container metadata.

Zero OS Management: The lack of underlying VMs minimizes the attack surface and cuts host management efforts.


👨‍💻 DevOps Engineer

Saif Ali - Computer Science Student 

GitHub: @saifali799

This repository is configured and maintained as a practical showcase of serverless cloud-native system design, automated delivery pipelines, and Infrastructure-as-Code.

