
# AWS Cloud Security & Compliance Automation

## Overview

This project implements a single-account AWS cloud security monitoring and compliance environment in US East (N. Virginia).

The environment combines Terraform-managed infrastructure, manually configured AWS security services, centralized logging, threat detection, compliance monitoring, and identity and access management.

## Architecture Diagram

```mermaid
flowchart TB

    subgraph AWS["AWS Account — us-east-1"]

        subgraph LOGGING["Centralized Logging and Encryption"]
            CT["AWS CloudTrail<br/>Multi-region trail<br/>Management events and validation"]
            S3["Centralized S3 Log Bucket<br/>Versioning and 90-day lifecycle<br/>SSE-KMS encryption<br/>Public access blocked"]
            KMS["AWS KMS<br/>Customer-managed key<br/>Automatic key rotation"]
            CW["CloudWatch Logs<br/>CloudTrail integration<br/>30-day retention"]
            ACCESS["S3 Access Log Bucket<br/>SSE-S3 encryption<br/>90-day lifecycle"]

            CT -->|"Trail delivery"| S3
            CT -->|"Log integration"| CW
            KMS -.->|"Encryption key"| S3
            S3 -->|"Access log delivery"| ACCESS
        end

        subgraph NETWORK["Network Security"]
            VPC1["Project VPC 1<br/>10.0.0.0/16"]
            VPC2["Project VPC 2"]
            SUBNET["Project Subnet<br/>10.0.1.0/24"]
            SG["Security Group<br/>No inbound rules"]
            FLOW["VPC Flow Logs<br/>Both project VPCs"]

            VPC1 --> SUBNET
            SUBNET --> SG
            VPC1 --> FLOW
            VPC2 --> FLOW
            FLOW -->|"Flow log delivery"| S3
        end

        subgraph DETECTION["Threat Detection and Compliance"]
            CONFIG["AWS Config<br/>All supported resource types<br/>Continuous recording"]
            GD["Amazon GuardDuty<br/>Threat detection"]
            SH["AWS Security Hub<br/>Foundational Security Best Practices"]
            MACIE["Amazon Macie<br/>Sensitive data discovery"]
            INSPECTOR["Amazon Inspector<br/>EC2 vulnerability scanning"]

            CONFIG -->|"Configuration delivery"| S3
            GD -->|"Security findings"| SH
            MACIE -->|"Security findings"| SH
            INSPECTOR -->|"Security findings"| SH
        end

        subgraph IDENTITY["Identity and Access Management"]
            IDC["AWS IAM Identity Center<br/>MFA required"]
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
    class VPC1,VPC2,SUBNET,SG,FLOW network
```

## Architecture Components

### 1. Centralized Logging

- AWS CloudTrail captures multi-region management events.
- Amazon S3 provides centralized, encrypted log storage.
- AWS KMS provides customer-managed encryption.
- Amazon CloudWatch Logs provides centralized monitoring.
- A separate S3 bucket receives server access logs.

### 2. Network Security

- Two project VPCs provide network isolation.
- A project subnet is configured within the primary VPC.
- The project security group has no inbound rules.
- VPC Flow Logs capture network traffic metadata for both VPCs.

### 3. Threat Detection and Compliance

- AWS Config records supported resource configurations.
- Amazon GuardDuty provides threat detection.
- AWS Security Hub centralizes security findings and evaluates foundational security controls.
- Amazon Macie provides sensitive data discovery.
- Amazon Inspector performs EC2 vulnerability scanning.

### 4. Identity and Access Management

- AWS IAM Identity Center provides centralized access management.
- MFA is required for project access.
- A dedicated Cloud Security Project Operator permission set provides limited operational permissions.
- A separate administrative access path is retained for recovery.

## Infrastructure Management

Terraform was used to manage selected infrastructure and security configurations.

Terraform formatting, validation, and final planning checks were completed successfully. The final Terraform plan reported no pending infrastructure changes.

Some AWS services and configurations were enabled or managed manually through the AWS Console and AWS CLI.

## Security Assessment

Prowler was used to evaluate the environment against AWS security and compliance frameworks.

Assessment results and remediation decisions are documented in the [Security Risk Register](risk-register.md).

## Important Notes

This diagram represents the implemented project architecture at a logical level. It does not imply that every service integration or security finding has been independently validated.

Some security findings remain open, deferred, or accepted as documented in the risk register.