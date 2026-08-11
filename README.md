# terraform-dev-box

A Terraform configuration that provisions a disposable, Docker-ready development environment on AWS EC2 — spin it up when you need it, tear it down when you don't.

Built as a hands-on way to move from clicking around the AWS Console to managing infrastructure as code.

## What it does

- Provisions an EC2 instance (Ubuntu 22.04, latest AMI resolved automatically via a Terraform data source)
- Creates a security group scoped to SSH access only
- Bootstraps the instance on boot with a `user_data` script that installs Docker and Git
- Outputs the instance's public IP once it's ready to connect

## Stack

- Terraform
- AWS (EC2, Security Groups, IAM)
- Ubuntu 22.04 LTS
- Docker

## Usage

\`\`\`bash
terraform init
terraform plan
terraform apply
\`\`\`

SSH into the box once it's up:

\`\`\`bash
ssh -i <your-key>.pem ubuntu@<instance_public_ip>
\`\`\`

Verify Docker installed correctly:

\`\`\`bash
docker --version
\`\`\`

When you're done, tear everything down cleanly:

\`\`\`bash
terraform destroy
\`\`\`

## Why

This started as a way to practice core Terraform concepts — providers, resources, variables, data sources, and the init → plan → apply → destroy workflow — against real AWS infrastructure instead of just reading docs. It's meant to be a safe, throwaway environment: no risk to production infrastructure, easy to reset, easy to reason about.

## Notes

- Uses a `data "aws_ami"` lookup instead of a hardcoded AMI ID, so it always resolves to the latest official Ubuntu 22.04 image for whatever region you deploy to.
- SSH access is open (`0.0.0.0/0`) by default for simplicity — tighten this to your own IP before using it for anything beyond quick testing.
- `.pem` keys and Terraform state files are excluded via `.gitignore` and are never committed.

---

Part of my self-directed Cloud & DevOps learning path. More at [github.com/0xApana](https://github.com/0xApana).