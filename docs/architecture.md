# Architecture

## Target design

```mermaid
flowchart LR
    subgraph ONPREM["On-premises lab (KVM)"]
        LAN["Lab LAN<br/>192.168.100.0/24"]
        GW["Linux gateway<br/>strongSwan (IPsec)<br/>FRR (BGP)"]
        LAN --- GW
    end

    subgraph AWS["AWS region"]
        VGW["Virtual Private Gateway<br/>BGP ASN 64512"]
        subgraph VPC["VPC 10.20.0.0/16"]
            RT["Private route table<br/>(route propagation)"]
            SN1["Private subnet AZ-a<br/>10.20.1.0/24"]
            SN2["Private subnet AZ-b<br/>10.20.2.0/24"]
            RT --- SN1
            RT --- SN2
        end
        VGW --- RT
        FL["VPC Flow Logs<br/>CloudWatch Logs"]
        VPC -.-> FL
    end

    GW == "IPsec tunnel 1 + BGP" ==> VGW
    GW == "IPsec tunnel 2 + BGP" ==> VGW
```

## What is built today

| Component | Status |
|---|---|
| VPC with two private subnets in two AZs | Done |
| Locked-down default security group | Done |
| VPC Flow Logs to CloudWatch Logs | Done |
| CI: `terraform fmt`, `terraform validate`, Checkov | Done |
| Virtual Private Gateway and Customer Gateway | Planned |
| Site-to-Site VPN with two tunnels | Planned |
| strongSwan + FRR on the on-prem Linux gateway | Planned |
| BGP route propagation into the private route table | Planned |
| Infracost cost estimate on pull requests | Planned |

## Address plan

| Network | CIDR |
|---|---|
| AWS VPC | 10.20.0.0/16 |
| Private subnet AZ-a | 10.20.1.0/24 |
| Private subnet AZ-b | 10.20.2.0/24 |
| On-prem lab LAN | 192.168.100.0/24 (planned) |

The on-prem range and the VPC range must never overlap, otherwise routing over the VPN breaks.
