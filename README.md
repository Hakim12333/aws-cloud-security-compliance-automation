
# AWS Cloud Security & Compliance Automation

A hands-on AWS cloud security engineering portfolio project focused on security monitoring, compliance assessment, infrastructure as code, identity and access management, and risk management.

## Project Overview

This project demonstrates the implementation and assessment of AWS security controls in a cloud environment. It brings together native AWS security services, Terraform infrastructure as code, Prowler security assessments, and documented risk-management decisions.

The objective was to build a security-focused AWS environment, evaluate its security posture against established frameworks, identify gaps, and document remediation priorities and accepted risks.

## Project Objectives

- Implement foundational AWS security controls.
- Centralize and protect cloud audit logging.
- Enable continuous security monitoring and threat detection.
- Assess AWS configurations against industry security benchmarks.
- Apply infrastructure as code using Terraform.
- Establish least-privilege access for project operations.
- Document security findings, remediation decisions, and residual risks.

## AWS Services and Security Controls

| AWS Service | Implementation |
|---|---|
| AWS CloudTrail | Multi-region management event logging, log file validation, and CloudWatch integration |
| Amazon S3 | Protected security log storage, encryption, versioning, lifecycle policies, and public access blocking |
| AWS KMS | Customer-managed encryption key and key rotation for security log storage |
| Amazon CloudWatch | Centralized logging, retention configuration, and data protection |
| AWS Config | Resource configuration recording and compliance monitoring |
| Amazon GuardDuty | Threat detection with CloudTrail, DNS, VPC Flow Logs, and S3 data event monitoring |
| AWS Security Hub | Centralized security findings and AWS Foundational Security Best Practices |
| Amazon Inspector | EC2 vulnerability scanning |
| Amazon Macie | Sensitive data discovery capability |
| Amazon VPC | Network segmentation and VPC Flow Logs |
| AWS IAM Identity Center | Dedicated project operator access and MFA |
| AWS Systems Manager | Public sharing restrictions and automation logging |
| EBS Snapshot Block Public Access | Public sharing protection for EBS snapshots |

## Infrastructure as Code

Terraform was used to manage and organize selected AWS infrastructure and security configurations.

The Terraform project includes configuration for:

- AWS provider and project configuration
- Networking
- Security logging
- CloudTrail and CloudWatch
- AWS Config
- GuardDuty
- Security Hub
- Security controls

Terraform validation and formatting checks were completed. A final Terraform plan reported no changes between the configuration and the existing managed infrastructure.

Environment-specific configuration and sensitive values are intentionally excluded from this public repository. The sanitized storage configuration is provided as an example and is not a complete standalone deployment configuration.

## Security Assessment with Prowler

Prowler was used to assess the AWS environment against multiple security and compliance frameworks.

**Baseline assessment results — December 13, 2026**

| Result | Checks | Percentage |
|---|---:|---:|
| Passed | 140 | 65.73% |
| Failed | 67 | 31.46% |
| Manual review | 6 | — |
| Total | 213 | 100% |

### Framework Assessment Results

| Framework | Passed | Failed |
|---|---:|---:|
| AWS Foundational Security Best Practices | 71 | 9 |
| NIST 800-53 Revision 5 | 55 | 14 |
| SOC 2 AWS | 53 | 25 |

These results represent Prowler's mapped checks and assessment output. They do not represent a formal audit, certification, or attestation of compliance.

## Risk Management and Remediation

Security findings were reviewed and documented in a project risk register.

The risk-management process included:

- Identifying critical and high-severity findings.
- Evaluating findings against the existing AWS environment.
- Prioritizing remediation based on risk and project scope.
- Documenting accepted risks and compensating controls.
- Recording deferred remediation and items requiring additional validation.

Some findings remain open or deferred. The project does not claim that all security findings have been remediated.

See [Risk Register](documentation/risk-register.md) for documented findings and decisions.

## Repository Structure

```text
aws-cloud-security-compliance-automation/
│
├── documentation/
│   ├── architecture.md
│   └── risk-register.md
│
├── iam/
│   └── cloud-security-operator-policy.example.json
│
├── terraform/
│   ├── cloudwatch.tf
│   ├── config.tf
│   ├── guardduty.tf
│   ├── logging.tf
│   ├── networking.tf
│   ├── providers.tf
│   ├── security.tf
│   ├── securityhub.tf
│   └── storage.tf.example
│
└── .gitignore
```

## Tools and Technologies

- Amazon Web Services (AWS)
- Terraform
- AWS CLI
- Prowler
- Python
- Git and GitHub
- IAM Identity Center
- Cloud security and compliance frameworks

## Security Considerations

This repository is intended for educational and portfolio demonstration purposes.

- Account-specific configuration and sensitive policy files are excluded.
- Raw Prowler reports are not published.
- Terraform state files, local credentials, and environment files are excluded.
- Example configuration files use sanitized values and placeholders.
- Review all configuration and potential costs before deploying resources in an AWS account.

## Project Documentation

- [Architecture Overview](documentation/architecture.md)
- [Security Risk Register](documentation/risk-register.md)

## Disclaimer

This project demonstrates practical cloud security engineering and security assessment activities in an AWS environment. It is not a production security certification, formal compliance audit, or guarantee of compliance with any regulatory framework.
