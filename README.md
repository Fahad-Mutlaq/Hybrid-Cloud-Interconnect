# Hybrid Cloud Interconnect

[![terraform-ci](https://github.com/fahad-mutlaq/Hybrid-Cloud-Interconnect/actions/workflows/terraform-ci.yml/badge.svg)](https://github.com/fahad-mutlaq/Hybrid-Cloud-Interconnect/actions/workflows/terraform-ci.yml)

A hybrid cloud lab that connects an on-premises Linux environment to an AWS VPC over an IPsec Site-to-Site VPN with BGP dynamic routing. Everything on the AWS side is defined in Terraform and checked in CI before it is merged.

> **Status: in progress.** The VPC baseline and the CI pipeline are done. The VPN, the on-prem gateway and BGP are next. See the [roadmap](#roadmap).

## Architecture

```mermaid
flowchart LR
    subgraph ONPREM["On-premises lab"]
        GW["Linux gateway<br/>strongSwan + FRR"]
    end
    subgraph AWS["AWS"]
        VGW["Virtual Private Gateway"]
        subgraph VPC["VPC 10.20.0.0/16"]
            SN["Private subnets<br/>2 AZs"]
        end
        VGW --- SN
    end
    GW == "IPsec + BGP" ==> VGW
```

More detail, including the address plan, is in [docs/architecture.md](docs/architecture.md).

## Repository layout

```
.
├── .github/workflows/terraform-ci.yml   # fmt, validate and Checkov on every PR
├── docs/
│   ├── architecture.md                  # diagram, address plan, build status
│   └── adr/                             # architecture decision records
└── terraform/
    ├── envs/lab/                        # the lab environment (run Terraform here)
    └── modules/vpc/                     # reusable VPC module
```

## What the VPC module creates

- A VPC with DNS support enabled
- Two private subnets in two Availability Zones (no public IPs)
- A private route table, ready for VPN route propagation
- The default security group with all rules removed
- VPC Flow Logs sent to CloudWatch Logs (365-day retention), with a least-privilege IAM role

## Prerequisites

- Terraform 1.6 or newer
- An AWS account and credentials configured locally (for example with `aws configure` or AWS SSO). Never commit credentials to this repository.

## Usage

```bash
cd terraform/envs/lab
cp terraform.tfvars.example terraform.tfvars   # adjust values if needed

terraform init
terraform fmt -check -recursive ../..
terraform validate
terraform plan
```

Only run `terraform apply` when you want to test in AWS, and destroy the lab when you are done:

```bash
terraform destroy
```

## CI pipeline

Every pull request that touches `terraform/` runs two jobs:

| Job | What it checks |
|---|---|
| fmt and validate | Code formatting and Terraform syntax/configuration errors |
| checkov security scan | Security misconfigurations in the Terraform code |

The pipeline does not deploy anything. It has read-only access to the repository.

## Security notes

- No secrets in the code. Real variable values go in `terraform.tfvars`, which is ignored by git.
- Skipped Checkov rules are documented in the code next to the resource, with the reason.
- The default security group is locked down so nothing uses it by accident.

## Cost

Creating the VPC and subnets is free. VPC Flow Logs and CloudWatch Logs are charged by the amount of log data. Once the VPN milestone is added, the Site-to-Site VPN connection is charged per hour while it exists, so always run `terraform destroy` after testing.

## Roadmap

- [x] VPC baseline module (private subnets, flow logs, locked default SG)
- [x] CI with `terraform fmt`, `terraform validate` and Checkov
- [x] Architecture diagram and first ADR
- [ ] Virtual Private Gateway, Customer Gateway and Site-to-Site VPN (two tunnels)
- [ ] On-prem Linux gateway on KVM with strongSwan (IPsec) and FRR (BGP)
- [ ] BGP route propagation and end-to-end connectivity test
- [ ] Infracost cost estimate as a comment on pull requests
- [ ] Remote state in S3
- [ ] GitHub Actions deployment to AWS using OIDC (no long-lived keys)
- [ ] Runbook: bring the tunnels up, verify BGP, and troubleshoot
