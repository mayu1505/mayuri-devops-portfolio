# Project 1: Highly Available AWS Infrastructure with Terraform

> **Status:** In progress — initial Terraform implementation committed; local validation and AWS deployment are still pending.

## Objective

Provision a small, multi-AZ AWS web tier using Terraform. A public Application Load Balancer distributes HTTP traffic to private EC2 instances managed by an Auto Scaling Group.

## Architecture

- One VPC spanning two Availability Zones.
- Two public subnets for the Application Load Balancer and NAT gateway.
- Two private subnets for the EC2 Auto Scaling Group.
- Internet Gateway for public-subnet internet access.
- NAT gateway for private-instance outbound access (enabled by default).
- Application Load Balancer, target group, and health check.
- Launch Template and Auto Scaling Group with two instances by default.
- Security groups allow HTTP from the internet to the ALB, and HTTP from the ALB to the instances. No inbound SSH rule is created.

## Repository layout

```text
aws-ha-infrastructure/
├── main.tf
├── variables.tf
├── outputs.tf
├── versions.tf
├── user_data.sh
├── terraform.tfvars.example
└── .gitignore
```

## Prerequisites

- An AWS account with permission to create VPC, subnet, route, Elastic IP, NAT Gateway, security group, EC2, ALB, and Auto Scaling resources.
- AWS CLI configured with a named profile or another credential method.
- Terraform CLI installed.
- A budget alert in AWS Billing before creating billable resources.

Check your local tools:

```bash
aws --version
terraform version
aws sts get-caller-identity
```

## Configure

From this directory:

```bash
cp terraform.tfvars.example terraform.tfvars
```

Edit the region, project name, and instance type if needed. Do not commit `terraform.tfvars`, credentials, or state files.

## Deploy

Review the plan before applying:

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

Type `yes` only after reviewing the resources and estimated cost implications.

After apply, open the `alb_dns_name` output in a browser:

```bash
terraform output -raw alb_dns_name
```

Refresh the page a few times and inspect the response to see which instance served the request.

## Validate and troubleshoot

- ALB target health: EC2 Console → Target Groups → Targets.
- Load balancer listeners and target group: EC2 Console → Load Balancers / Target Groups.
- Auto Scaling activity: EC2 Console → Auto Scaling Groups → Activity.
- Instance bootstrapping: EC2 Console → Instances → select instance → Actions → Monitor and troubleshoot → Get system log.
- Check that the private subnet route table points to the NAT gateway when NAT is enabled.
- Check that the instance security group allows TCP/80 from the ALB security group, not from the whole internet.
- Check the ALB health-check path `/` and target port `80`.

## Cost and safety notes

- NAT gateways, public IPv4 addresses, ALB hours, data transfer, and EC2 instances can incur charges.
- NAT is enabled by default so private instances can install the web server during bootstrap. For a cheaper lab, set `enable_nat_gateway = false`, but private instances will not have general outbound internet access and the bootstrap installation may fail unless you provide an alternate package/image path.
- A single NAT gateway is the default cost-optimized option. Set `nat_gateway_per_az = true` for AZ-local NAT egress and better egress availability, at additional cost.
- This is a learning implementation, not a production security certification. HTTPS, WAF, SSM access, centralized logging, and stronger deployment controls are planned improvements.
- Destroy resources when finished:

```bash
terraform destroy
```

## Next implementation iterations

- Add reusable Terraform modules and an S3 remote backend with state locking and encryption.
- Add SSM-based administration so operators do not need inbound SSH.
- Add HTTPS, centralized logging, stronger observability, and automated failure tests.

Do not describe the project as production-ready until those controls are implemented and tested.
