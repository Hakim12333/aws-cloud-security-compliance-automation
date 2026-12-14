# AWS Cloud Security Architecture

## Overview

This project implements a single-account AWS cloud security monitoring
and compliance environment in US East (N. Virginia), using Terraform
and manually configured AWS security services.

## Architecture Diagram

```mermaid
flowchart TB
    subgraph AWS["AWS Management Account — us-east-1"]

        subgraph LOGGING["Centralized Logging"]
            CT["AWS CloudTrail<br/>Multi-region trail<br/>Global events and validation"]
            S3["S3 Centralized Log Bucket<br/>Versioning • 90-day lifecycle<br/>KMS encryption • Public access blocked"]
            KMS["AWS KMS<br/>Customer-managed key<br/>Key rotation enabled"]
            CW["CloudWatch Logs<br/>CloudTrail monitoring<br/>30-day retention"]
            ACCESS["S3 Access Log Bucket<br/>SSE-S3 • 90-day lifecycle"]

            CT --> S3
            CT --> CW
            KMS --> S3
            S3 --> ACCESS
        end

        subgraph NETWORK["Network Security"]
            VPC1["Project VPC<br/>10.0.0.0/16"]
            SUBNET["Subnet<br/>10.0.1.0/24"]
            SG["Security Group<br/>No inbound rules"]
            FLOW["VPC Flow Logs<br/>Both project VPCs"]

            VPC1 --> SUBNET
            SUBNET --> SG
            VPC1 --> FLOW
            FLOW --> S3
        end

        subgraph DETECTION["Threat Detection and Compliance"]
            CONFIG["AWS Config<br/>All supported resource types"]
            GD["Amazon GuardDuty<br/>Threat detection"]
            SH["AWS Security Hub<br/>Foundational Security Best Practices"]
            MACIE["Amazon Macie<br/>S3 data security"]
            INSPECTOR["Amazon Inspector<br/>EC2 vulnerability scanning"]

            CONFIG --> S3
            GD --> SH
            MACIE --> SH
            INSPECTOR --> SH
        end

        subgraph IDENTITY["Identity and Access Management"]
            IDC["IAM Identity Center<br/>MFA required"]
            ADMIN["Administrator Access<br/>Administrative recovery path"]
            OPERATOR["Cloud Security Project Operator<br/>Limited permission set<br/>2-hour session"]

            IDC --> ADMIN
            IDC --> OPERATOR
        end
    end

    classDef logging fill:#dbeafe,stroke:#2563eb,color:#111827
    classDef security fill:#dcfce7,stroke:#16a34a,color:#111827
    classDef identity fill:#fef3c7,stroke:#d97706,color:#111827
    classDef network fill:#f3e8ff,stroke:#9333ea,color:#111827

    class CT,S3,KMS,CW,ACCESS logging
    class CONFIG,GD,SH,MACIE,INSPECTOR security
    class IDC,ADMIN,OPERATOR identity
    class VPC1,SUBNET,SG,FLOW network