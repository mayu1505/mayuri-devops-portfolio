# Mayuri | DevOps Portfolio

**DevOps Engineer • AWS • Terraform • CI/CD • Docker • Kubernetes • Linux • Monitoring**

Welcome to my DevOps portfolio. This repository showcases hands-on cloud and DevOps implementations, infrastructure automation, deployment pipelines, and operational troubleshooting.

## About

I enjoy building reliable cloud infrastructure and automating software delivery. My focus areas include:

- AWS cloud infrastructure and networking
- Infrastructure as Code with Terraform
- CI/CD automation with GitHub Actions
- Containerization with Docker and Kubernetes
- Linux administration and troubleshooting
- Monitoring and observability with Prometheus, Grafana, and Amazon CloudWatch

## Technical Skills

| Area | Tools and Technologies |
|---|---|
| Cloud | AWS – EC2, VPC, S3, IAM, ALB, Auto Scaling, RDS, EKS |
| Infrastructure as Code | Terraform |
| CI/CD | GitHub Actions |
| Containers | Docker, Kubernetes |
| Operating Systems | Linux |
| Monitoring | Prometheus, Grafana, Amazon CloudWatch |
| Version Control | Git, GitHub |

## Flagship Projects

These projects are planned as practical, end-to-end implementations. Each will include architecture, source code, deployment instructions, validation evidence, troubleshooting scenarios, and lessons learned. Status will be updated only as work is completed.

### 1. Production-Style Highly Available AWS Infrastructure

**Focus:** Build and validate a secure, resilient AWS environment using Terraform.

- Design a VPC across multiple Availability Zones.
- Configure public and private subnets, route tables, internet/NAT connectivity, and security groups.
- Deploy an application tier using EC2, an Application Load Balancer, and an Auto Scaling Group.
- Configure health checks and demonstrate recovery from an unhealthy instance.
- Use Terraform modules and remote state with secure state management.
- Document architecture decisions, validation, cost considerations, and failure testing.

**Status:** Terraform implementation committed; local formatting and validation passed. Historical hands-on deployment was reported; fresh AWS runtime verification remains separate.

### 2. End-to-End DevSecOps CI/CD Pipeline

**Focus:** Automate application build, checks, containerization, and deployment.

- Create a GitHub Actions workflow triggered by code changes.
- Run automated validation and tests.
- Build and scan a Docker image for known vulnerabilities.
- Publish the image to a container registry.
- Deploy the application to Kubernetes using declarative manifests.
- Verify rollout health and document a safe rollback procedure.

**Status:** Initial implementation committed; local Docker and GitHub Actions validation are the next steps.

### 3. Cloud Monitoring, Alerting & Incident Response

**Focus:** Monitor an application and infrastructure, detect failures, and document recovery.

- Collect metrics and build dashboards with Prometheus and Grafana.
- Configure AWS CloudWatch metrics, logs, and alarms.
- Monitor host resources, application availability, and load-balancer target health.
- Simulate incidents such as high resource usage and unhealthy application targets.
- Follow a structured investigation: alert, evidence collection, root cause, remediation, and verification.
- Document incident timelines, useful commands, and preventive actions.

**Status:** Planned

## What Each Project Will Include

1. Problem statement and requirements
2. Architecture diagram and design decisions
3. Complete implementation code and configuration
4. Setup and deployment instructions
5. Testing and validation evidence
6. Troubleshooting and failure scenarios
7. Security and cost considerations
8. Lessons learned and future improvements

## Repository Structure

```text
mayuri-devops-portfolio/
├── README.md
├── aws-ha-infrastructure/
├── devsecops-cicd/
└── monitoring-incident-response/
```

Folders and implementation files will be added as each project is developed. Planned work is clearly labelled and will not be presented as completed implementation.

## Connect

- GitHub: [@mayu1505](https://github.com/mayu1505)

---

*Build. Automate. Monitor. Troubleshoot. Improve.*
