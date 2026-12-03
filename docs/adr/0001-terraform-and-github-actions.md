# ADR 0001: Use Terraform and GitHub Actions for the lab

- Status: Accepted
- Date: 2026-12-03

## Context

The project connects an on-prem Linux lab to AWS over a Site-to-Site VPN. The AWS side has many pieces (VPC, subnets, gateways, VPN, routing, logging). Building them by hand in the console is slow, hard to repeat, and easy to forget to clean up, which costs money.

I also want every change to be checked before it is merged, both for mistakes and for security issues.

## Decision

- Define all AWS resources with Terraform, split into a reusable `vpc` module and a `lab` environment.
- Use GitHub Actions to run `terraform fmt`, `terraform validate` and a Checkov scan on every pull request.
- Keep Terraform state local for now. Move to a remote S3 backend later.
- When a Checkov rule is skipped, the reason is written next to the resource in the code.

## Consequences

- The whole lab can be created and destroyed with one command, so it only costs money while I am testing.
- Security problems show up in the pull request before anything is deployed.
- Local state works for a single person but is not safe for a team. That is why the S3 backend is on the roadmap.
- The CI does not deploy anything yet. Deployment from GitHub Actions will need AWS access through OIDC, which is planned.
