# Project 1: Highly Available AWS Infrastructure with Terraform

> **Status:** In progress — Terraform implementation committed and local formatting/validation checks passed. AWS deployment and live infrastructure testing are pending.

## Overview

This project provisions a small, multi-AZ AWS web tier using Terraform. An internet-facing Application Load Balancer (ALB) routes HTTP requests to EC2 instances in private subnets. The instances are managed by an Auto Scaling Group (ASG) and created from a Launch Template.

The goal is to demonstrate infrastructure-as-code practices, network segmentation, load balancing, autoscaling configuration, and basic infrastructure troubleshooting.

## Architecture

```mermaid
flowchart TB
    U[Internet user] --> ALB[Application Load Balancer<br/>Public subnets]
    subgraph VPC[VPC across two Availability Zones]
      subgraph AZ1[Availability Zone 1]
        P1[Public subnet]
        PR1[Private subnet]
        EC1[EC2 web instance]
        NAT[NAT Gateway]
        P1 --- NAT
        PR1 --- EC1
      end
      subgraph AZ2[Availability Zone 2]
        P2[Public subnet]
        PR2[Private subnet]
        EC2[EC2 web instance]
        P2 --- PR2
        PR2 --- EC2
      end
      ALB --> EC1
      ALB --> EC2
      EC1 --- ASG[Auto Scaling Group]
      EC2 --- ASG
      IGW[Internet Gateway] --- P1
      IGW --- P2
      NAT --> IGW
    end
```

### Main components

- **VPC:** One VPC with subnets distributed across two Availability Zones.
- **Public subnets:** Host the internet-facing ALB and NAT Gateway.
- **Private subnets:** Host EC2 instances managed by the ASG.
- **Internet Gateway:** Provides internet connectivity for public subnets.
- **NAT Gateway:** Provides outbound internet access for private instances; enabled by default.
- **Application Load Balancer:** Receives HTTP traffic and forwards it to the target group.
- **Target group:** Uses an HTTP health check on path `/` and port `80`.
- **Launch Template and Auto Scaling Group:** Launch and manage two instances by default, with configurable capacity.
- **Security groups:** Allow inbound HTTP from the internet to the ALB and from the ALB security group to the EC2 instances. No inbound SSH rule is configured.
- **Instance metadata:** The Launch Template requires IMDSv2.

## AWS services and tools

- Amazon VPC, subnets, route tables, Internet Gateway, NAT Gateway, and Elastic IP
- Application Load Balancer and target group
- Amazon EC2, Launch Template, and Auto Scaling
- AWS Identity and Access Management (IAM) instance profile/role configuration
- Terraform and AWS CLI

## Repository structure

```text
aws-ha-infrastructure/
├── main.tf
├── variables.tf
├── outputs.tf
├── versions.tf
├── user_data.sh
├── terraform.tfvars.example
├── .terraform.lock.hcl
├── .gitignore
└── README.md
```

## Prerequisites

- Terraform CLI **1.9.0 or later**.
- AWS CLI installed and configured.
- An AWS account with permissions to create the VPC, networking, security group, IAM, EC2, load-balancing, and Auto Scaling resources used by this configuration.
- An AWS Budget or billing alert configured before creating billable resources.

Verify the local tools and AWS identity:

```bash
terraform version
aws --version
aws sts get-caller-identity
```

The identity command should succeed before running an AWS-backed Terraform plan.

## Setup and deployment

Run these commands from the `aws-ha-infrastructure` directory.

### 1. Clone the repository and enter the project

```bash
git clone https://github.com/mayu1505/mayuri-devops-portfolio.git
cd mayuri-devops-portfolio/aws-ha-infrastructure
```

If the repository is already cloned, change into the project directory instead.

### 2. Configure variables

```bash
cp terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars` to set the AWS region, project name, instance type, and any other required values. The example file documents the available inputs.

Do not commit `terraform.tfvars`, AWS credentials, or Terraform state files.

### 3. Initialize and validate

```bash
terraform init
terraform fmt -recursive
terraform validate
```

### 4. Review and apply

```bash
terraform plan
terraform apply
```

Review the proposed resources and their cost implications before applying. Confirm the apply only when you are ready to create the resources.

### 5. Access the web endpoint

After a successful apply, retrieve the ALB DNS name:

```bash
terraform output -raw alb_dns_name
```

Open the hostname using `http://` in a browser. Refresh the page to observe responses from the web instances. This is a manual smoke test, not proof of every failover or scaling scenario.

### 6. Clean up

When testing is complete, destroy the resources to avoid ongoing charges:

```bash
terraform destroy
```

Review the destroy plan before confirming.

## Validation and testing

### Completed locally

- `terraform fmt` — formatting applied.
- `terraform fmt -check` — formatting check passed.
- `terraform validate` — Terraform configuration validation passed.
- `git diff --check` — no whitespace errors reported.

### Pending AWS-backed tests

These checks require valid AWS credentials and a deployed environment:

- Run `terraform plan` and review the proposed infrastructure.
- Confirm ALB targets become healthy.
- Verify HTTP access through the ALB DNS name.
- Confirm the ASG maintains the configured desired capacity.
- Exercise instance replacement and observe target health during recovery.
- Verify the instances are in private subnets and are not directly reachable from the public internet.

**Current limitation:** AWS deployment and live integration tests have not yet been completed. A successful `terraform validate` checks configuration consistency; it does not create resources or prove runtime behavior.

## Troubleshooting guide

- **Terraform cannot find AWS credentials:** Check the configured AWS profile or credential source, then run `aws sts get-caller-identity`.
- **ALB targets are unhealthy:** Check the target group health-check path (`/`), protocol, port (`80`), instance status, and web-server startup logs.
- **ALB cannot reach an instance:** Confirm the instance security group allows TCP/80 from the ALB security group. Do not open the instance security group to the whole internet.
- **Web server bootstrap fails:** Inspect the EC2 system log and cloud-init output. Confirm the private subnet has outbound connectivity through NAT when NAT is enabled.
- **Private instances cannot reach package repositories:** Check the private route table's default route to the NAT Gateway, NAT Gateway status, public subnet route to the Internet Gateway, and relevant security-group/NACL rules.
- **ASG instances do not launch:** Review Auto Scaling activity history, subnet/AZ configuration, Launch Template settings, and IAM permissions.

Useful AWS Console locations:

- **Target health:** EC2 → Target Groups → Targets.
- **Load balancer/listeners:** EC2 → Load Balancers.
- **Scaling activity:** EC2 → Auto Scaling Groups → Activity.
- **Instance boot logs:** EC2 → Instances → select instance → Actions → Monitor and troubleshoot → Get system log.

## Security considerations

- EC2 instances are placed in private subnets.
- The instance security group accepts web traffic only from the ALB security group.
- No inbound SSH access is configured.
- IMDSv2 is required by the Launch Template.
- Sensitive variable files, credentials, and state files must not be committed.
- This is a learning project, not a production security certification. HTTPS, AWS WAF, SSM-based administration, centralized logging, and additional deployment controls are future improvements.

## Cost considerations

This infrastructure can incur charges even when it is used for learning:

- NAT Gateway hourly and data-processing charges.
- Application Load Balancer hourly and capacity-unit charges.
- EC2 instance and EBS storage charges.
- Public IPv4 address, Elastic IP, and data-transfer charges where applicable.

NAT is enabled by default so private instances can install the web server during bootstrap. Setting `enable_nat_gateway = false` can reduce costs, but private instances will not have general outbound internet access; package installation may fail unless an alternative package or image path is provided.

A single NAT Gateway is the default cost-conscious configuration, but it creates a shared egress dependency in one Availability Zone. Setting `nat_gateway_per_az = true` provides AZ-local NAT egress and improves egress availability, at additional cost.

Use an AWS Budget, monitor resource usage, and run `terraform destroy` when the lab is finished.

## Future improvements

- Add reusable Terraform modules.
- Add an encrypted S3 remote backend and state locking.
- Add SSM-based administration.
- Add HTTPS and AWS WAF.
- Add centralized logs, metrics, and alerting.
- Add automated tests for instance replacement, health checks, and multi-AZ behavior.

The project will only be described as production-ready if the required security, reliability, and operational controls are implemented and tested.
