# Mayuri | DevOps Portfolio

**DevOps • AWS • Terraform • CI/CD • Docker • Kubernetes • Linux • Monitoring**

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

Each project is developed with architecture, implementation, setup instructions, validation evidence, troubleshooting scenarios, and lessons learned. Status is updated only when work is actually completed and verified.

### 1. Production-Style Highly Available AWS Infrastructure

**Focus:** Build and validate a resilient AWS environment using Terraform.

- Design a VPC across multiple Availability Zones.
- Configure public and private subnets, route tables, internet/NAT connectivity, and security groups.
- Deploy an application tier using EC2, an Application Load Balancer, and an Auto Scaling Group.
- Configure health checks and document recovery from an unhealthy instance.
- Document architecture decisions, validation, cost considerations, and failure testing.

**Status:** Terraform implementation committed; formatting and `terraform validate` passed locally. A fresh AWS plan and runtime verification remain pending valid AWS credentials.

[View Project 1](./aws-ha-infrastructure/)

### 2. End-to-End DevSecOps CI/CD Pipeline

**Focus:** Automate application checks, containerization, security scanning, and image publishing.

- Run Dockerfile linting with Hadolint.
- Build the application image with Docker.
- Scan the image using Trivy with a HIGH/CRITICAL vulnerability gate.
- Publish versioned images to GitHub Container Registry (GHCR) from the `main` branch workflow.
- Document local runtime checks and future deployment/rollback extensions.

**Status:** GitHub Actions validation and GHCR image publishing succeeded. Local container build and HTTP response were also verified; independent pull-and-run of the final published image remains pending.

[View Project 2](./devsecops-cicd/)

### 3. Cloud Monitoring, Alerting & Incident Response

**Focus:** Monitor host, container, and application health; detect failures; and document recovery.

- Collect host metrics with Node Exporter and container metrics with cAdvisor.
- Probe application availability with Blackbox Exporter.
- Store metrics and evaluate alert rules with Prometheus.
- Visualize metrics with Grafana and route alerts through Alertmanager.
- Simulate application and exporter failures, investigate symptoms, remediate, and verify recovery.
- Add AWS CloudWatch integration as a later extension when cloud credentials are available.

**Status:** Local Docker Compose validation passed; all expected Prometheus targets were UP. Grafana data source, Explore metrics, and CPU, memory, container-memory, and application-availability panels were created. Application-down alert firing and recovery were verified; Node Exporter scrape failure and recovery were also verified. See the project README for remaining tests.

[View Project 3](./cloud-monitoring-incident-response/)

## What Each Project Includes

1. Problem statement and requirements
2. Architecture and design decisions
3. Implementation code and configuration
4. Setup instructions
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
└── cloud-monitoring-incident-response/
```

Planned work is clearly labelled and is not presented as completed implementation.

## Connect

- GitHub: [@mayu1505](https://github.com/mayu1505)

---

*Build. Automate. Monitor. Troubleshoot. Improve.*
