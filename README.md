# custom-tf-modules

Reusable, composable Terraform modules for provisioning core AWS infrastructure — EC2 compute, an
IAM user, and an RDS MySQL database — wired together from a single root module with remote S3 state.

This repo demonstrates a clean, modular Terraform layout: small single-purpose child modules under
`modules/`, composed by a root module that passes variables down and exposes outputs back up.

## Architecture

```
.
├── backend.tf          # Remote state in S3
├── provider.tf         # AWS provider (pinned)
├── main.tf             # Root module — composes the child modules
├── variables.tf        # Root input variables
├── outputs.tf          # Root outputs (surfaced from child modules)
└── modules/
    ├── ec2/            # aws_instance
    ├── iam/            # aws_iam_user
    └── rds/            # aws_db_instance (MySQL 8.0)
```

```mermaid
graph TD
    root[Root module] --> ec2[modules/ec2<br/>aws_instance]
    root --> iam[modules/iam<br/>aws_iam_user]
    root --> rds[modules/rds<br/>aws_db_instance MySQL]
    root -. remote state .-> s3[(S3 backend)]
```

## What this demonstrates

- Module composition and a clear root-vs-child separation
- Pinned provider versions for reproducible builds
- Remote state on S3
- Sensitive variable handling for secrets (DB password)
- Documented inputs and outputs

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/downloads) >= 1.3
- An AWS account with credentials configured (`aws configure` or environment variables)
- An existing S3 bucket for remote state (see `backend.tf`)

## Inputs

| Variable | Type | Description |
|----------|------|-------------|
| `instance_name` | string | Name tag for the EC2 instance |
| `instance_type` | string | EC2 instance type (e.g. `t3.micro`) |
| `ami_id` | string | AMI ID for the EC2 instance |
| `iam_user_name` | string | Name of the IAM user to create |
| `db_name` | string | Name of the RDS database |
| `allocated_storage` | number | RDS storage size in GB |
| `rds_instance_class` | string | RDS instance class (e.g. `db.t3.micro`) |
| `db_username` | string | RDS master username |
| `db_password` | string (sensitive) | RDS master password — pass via env var or a tfvars file, never commit it |
| `db_parameter_group_name` | string | RDS parameter group name |

## Outputs

| Output | Description |
|--------|-------------|
| `ec2_instance_id` | ID of the created EC2 instance |
| `ec2_public_ip` | Public IP of the EC2 instance |
| `iam_user_arn` | ARN of the created IAM user |
| `rds_endpoint` | Connection endpoint for the RDS instance |

## Usage

1. Update the S3 backend bucket in `backend.tf` to a bucket you own.
2. Copy the example variables file and fill in your values:

   ```bash
   cp terraform.tfvars.example terraform.tfvars
   # edit terraform.tfvars — do NOT commit it (already gitignored)
   ```

3. Initialise, review, and apply:

   ```bash
   terraform init
   terraform fmt -check
   terraform validate
   terraform plan
   terraform apply
   ```

4. Tear everything down when finished:

   ```bash
   terraform destroy
   ```

## Security notes

- `db_password` is marked `sensitive` and must never be committed. Prefer `TF_VAR_db_password`
  as an environment variable, or a secrets manager, over a plaintext tfvars file.
- `terraform.tfvars`, state files, and `.terraform/` are gitignored.
- This is a learning/reference module. Before production use, add: security groups scoped to least
  privilege, encryption at rest for RDS, Multi-AZ, and a restricted IAM policy rather than a bare user.

## License

MIT


---

<div align="center">

### Built by

**Durrell Gemuh** - Founder @ NextGen Playground | DevOps & Cloud Infrastructure Engineer | AWS Community Builder

[![Portfolio](https://img.shields.io/badge/Portfolio-durrellgemuh.com-000?style=flat-square&logo=vercel)](https://durrellgemuh.com)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-durrello-0A66C2?style=flat-square&logo=linkedin)](https://www.linkedin.com/in/durrello/)
[![Dev.to](https://img.shields.io/badge/Dev.to-durrello-0A0A0A?style=flat-square&logo=devdotto)](https://dev.to/durrello)
[![X](https://img.shields.io/badge/X-@durrelloo-000?style=flat-square&logo=x)](https://x.com/durrelloo)
[![GitHub](https://img.shields.io/badge/GitHub-durrello-181717?style=flat-square&logo=github)](https://github.com/durrello)
[![Email](https://img.shields.io/badge/Email-durrell.gemuh.a@gmail.com-EA4335?style=flat-square&logo=gmail)](mailto:durrell.gemuh.a@gmail.com)

---

⭐ **Star this repo** if you found it useful - it helps others discover it!

</div>
