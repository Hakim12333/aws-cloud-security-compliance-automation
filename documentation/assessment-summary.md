
# AWS Security Assessment Summary

## Assessment Overview

A baseline security assessment was performed using Prowler against the AWS cloud security environment.

| Assessment Detail | Result |
|---|---|
| Assessment date | December 13, 2026 |
| Assessment tool | Prowler v5.54.0 |
| AWS region | us-east-1 |
| Total checks | 213 |
| Passed checks | 140 (65.73%) |
| Failed checks | 67 (31.46%) |
| Manual checks | 6 |

These results represent the assessment at the time of the baseline scan. They are not a certification or independent audit.

## Framework Mapping

Prowler mapped assessment checks to several security frameworks:

| Framework | Passed | Failed | Pass Rate |
|---|---:|---:|---:|
| AWS Foundational Security Best Practices | 71 | 9 | 88.75% |
| NIST SP 800-53 Revision 5 | 55 | 14 | 79.71% |
| SOC 2 (AWS mapping) | 53 | 25 | 67.95% |

Framework mappings may overlap. These figures should not be added together or interpreted as independent certifications.

## Remediation and Risk Management

The assessment was used to identify security gaps and prioritize remediation.

Remediation work included improvements to:

- AWS Organizations tag-policy enforcement.
- AI services opt-out configuration.
- IAM password policy configuration.
- SSM logging and compliance configuration.
- Network access control configuration.

Additional findings were documented for tracking and risk review.

Some findings remain open, deferred, or accepted based on project scope and available implementation time. The risk register documents the outstanding items and their disposition.

## Outstanding Risk Areas

Areas requiring further review include:

- Broad administrative permissions and AdministratorAccess assignments.
- IAM role trust-policy validation.
- Security Hub delegated administrator configuration.
- AWS Config organization-level aggregation.
- Optional GuardDuty protection capabilities.
- Additional network and service-level security findings.

These items should not be interpreted as remediated unless separately validated.

## Assessment Limitations

- This was a point-in-time assessment.
- Results reflect the configured AWS environment at the time of scanning.
- Prowler findings require contextual review before remediation decisions.
- Framework mappings do not establish compliance certification.
- Raw assessment reports are intentionally excluded from the public repository to avoid exposing account-specific information.

## Supporting Documentation

- [Architecture](architecture.md)
- [Risk Register](risk-register.md)

## Conclusion

The assessment provided a measurable security baseline and helped guide remediation priorities across identity, logging, network security, and compliance monitoring.

The project demonstrates the use of infrastructure as code, AWS-native security services, automated security assessment, and documented risk management.
