# AWS Cloud Security & Compliance Automation
## Security Findings Risk Register

**Assessment date:** December 13, 2026
**AWS account:** [REDACTED]
**Region:** us-east-1
**Assessment tool:** Prowler v5.54.0
**Baseline report:** Prowler CSV baseline (December 13, 2026)

---

## 1. Executive Summary

The AWS security assessment identified 13 Critical and High severity findings:

- **1 Critical**
- **12 High**

The project prioritized foundational security controls, centralized logging, threat detection, configuration monitoring, encryption, and IAM access separation.

Due to project time constraints and the single-account laboratory scope, the remaining findings are documented for risk tracking rather than all being remediated.

A finding marked as deferred, accepted, or pending validation must not be interpreted as remediated.

## 2. Critical Findings

### CR-001 — AdministratorAccess Policy

- **Severity:** Critical
- **Check ID:** `iam_aws_attached_policy_no_administrative_privileges`
- **Resource:** AWS-managed `AdministratorAccess`
- **Status:** Accepted risk with compensating controls
- **Evidence:** Prowler baseline identifies the AWS-managed administrative policy.
- **Risk:** Broad administrative permissions increase the potential impact of compromised credentials.
- **Compensating controls:**
  - IAM Identity Center MFA requirement configured.
  - Two-hour permission-set session duration.
  - Separate `CloudSecurityProjectOperator` permission set created.
  - Separate operator identity created and verified without AdministratorAccess.
  - Existing administrative identity retained for recovery.
- **Follow-up:** Review the continued need for administrative access and consider further privilege reduction.

**Disposition:** The administrative policy remains in place. This finding is not remediated.

## 3. High Findings

### HI-001 — AdministratorAccess Role

- **Check ID:** `iam_role_administratoraccess_policy`
- **Resource:** `AWSReservedSSO_AdministratorAccess_43b2e2d1ee3c5c30`
- **Status:** Accepted risk with compensating controls.
- **Risk:** The role provides broad administrative access.
- **Evidence:** Existing IAM Identity Center administrative permission set.
- **Controls:** MFA requirement, limited operator alternative, and two-hour session duration.
- **Follow-up:** Review administrative access assignments periodically.

### HI-002 — Bedrock AgentCore Payment Role Separation

- **Check ID:** `bedrockagentcore_payments_process_payment_role_separation`
- **Resource:** `AWSReservedSSO_AdministratorAccess_43b2e2d1ee3c5c30`
- **Status:** Workload-specific exception; scope validation required.
- **Evidence:** No AgentCore gateways or agent runtimes were returned by the service inventory commands.
- **Risk:** Combining payment-session creation and payment processing permissions could create separation-of-duties concerns.
- **Follow-up:** Reassess if AgentCore payment functionality is introduced.

### HI-003 — AWS Config Organization Aggregator

- **Check ID:** `config_delegated_admin_and_org_aggregator_all_regions`
- **Status:** Deferred; single-account lab limitation.
- **Evidence:** No organization configuration aggregator was returned by the account inventory.
- **Existing control:** AWS Config recorder configured for supported resources and global resource types.
- **Risk:** Lack of centralized organization-wide configuration visibility.
- **Follow-up:** Revisit if the project expands to multiple AWS accounts.

### HI-004 — GuardDuty AI Protection

- **Check ID:** `guardduty_ai_protection_enabled`
- **Resource:** GuardDuty detector in us-east-1
- **Status:** Deferred enhancement.
- **Evidence:** AI Protection was reported disabled.
- **Risk:** Reduced specialized threat detection coverage for supported AI workloads.
- **Follow-up:** Evaluate feature applicability and additional charges before enabling.

### HI-005 — GuardDuty Delegated Administrator

- **Check ID:** `guardduty_delegated_admin_enabled_all_regions`
- **Status:** Deferred; single-account lab limitation.
- **Evidence:** No GuardDuty delegated administrator was returned by AWS Organizations.
- **Existing control:** GuardDuty enabled in the project account.
- **Risk:** No centralized organization-wide GuardDuty administration.
- **Follow-up:** Reassess when deploying a multi-account security architecture.

### HI-006 — GuardDuty Runtime Monitoring

- **Check ID:** `guardduty_runtime_monitoring_enabled`
- **Resource:** GuardDuty detector in us-east-1
- **Status:** Deferred enhancement.
- **Evidence:** Runtime Monitoring and EKS Runtime Monitoring were disabled.
- **Risk:** Reduced runtime threat detection for supported compute workloads.
- **Follow-up:** Evaluate when EC2, ECS, or EKS workloads are introduced and assess additional charges.

### HI-007 — AccountFullAccessRole Confused Deputy Protection

- **Check ID:** `iam_role_cross_service_confused_deputy_prevention`
- **Resource:** `AccountFullAccessRole`
- **Status:** Pending AWS trust-policy validation.
- **Risk:** Inadequate cross-service trust restrictions could expose the role to confused deputy attacks.
- **Follow-up:** Verify the AWS-managed service trust requirements and applicable source restrictions before modifying the role.

### HI-008 — AWSManagedBudgetsSpendLimitManagementRole

- **Check ID:** `iam_role_cross_service_confused_deputy_prevention`
- **Resource:** `AWSManagedBudgetsSpendLimitManagementRole`
- **Status:** Pending AWS trust-policy validation.
- **Risk:** Insufficient trust restrictions could permit unintended cross-service role assumption.
- **Follow-up:** Validate AWS service trust requirements before making changes.

### HI-009 — AWSManagedIdCManagementRole

- **Check ID:** `iam_role_cross_service_confused_deputy_prevention`
- **Resource:** `AWSManagedIdCManagementRole`
- **Status:** Pending AWS trust-policy validation.
- **Risk:** Insufficient trust restrictions could permit unintended cross-service role assumption.
- **Follow-up:** Validate AWS IAM Identity Center service trust requirements.

### HI-010 — AWSManagedSettingsAdminRole

- **Check ID:** `iam_role_cross_service_confused_deputy_prevention`
- **Resource:** `AWSManagedSettingsAdminRole`
- **Status:** Pending AWS trust-policy validation.
- **Risk:** Insufficient trust restrictions could permit unintended cross-service role assumption.
- **Follow-up:** Validate AWS service trust requirements before modifying the role.

### HI-011 — AWSManagedSettingsReadOnlyRole

- **Check ID:** `iam_role_cross_service_confused_deputy_prevention`
- **Resource:** `AWSManagedSettingsReadOnlyRole`
- **Status:** Pending AWS trust-policy validation.
- **Risk:** Insufficient trust restrictions could permit unintended cross-service role assumption.
- **Follow-up:** Validate AWS service trust requirements before modifying the role.

### HI-012 — Security Hub Delegated Administrator

- **Check ID:** `securityhub_delegated_admin_enabled_all_regions`
- **Resource:** Security Hub default hub
- **Status:** Deferred; single-account lab limitation.
- **Evidence:** No Security Hub delegated administrator was returned by AWS Organizations.
- **Existing control:** Security Hub enabled with AWS Foundational Security Best Practices.
- **Risk:** No centralized organization-wide Security Hub administration.
- **Follow-up:** Reassess if the environment expands to multiple accounts.

## 4. Risk Management Approach

The project uses the following dispositions:

| Disposition | Meaning |
|---|---|
| Accepted risk | Risk retained with documented compensating controls and ownership. |
| Deferred | Remediation postponed due to scope, cost, or time constraints. |
| Exception | Control is not currently applicable to the defined laboratory workload, subject to validation. |
| Pending validation | More evidence is required before deciding whether remediation is necessary. |
| Remediated | Evidence confirms the finding has been resolved. |

## 5. Project Security Controls

The following security capabilities have been implemented or configured:

- CloudTrail multi-region logging and log validation.
- S3 log storage with encryption, versioning, lifecycle management, and public access blocking.
- AWS KMS encryption key with rotation.
- AWS Config resource recording.
- Amazon GuardDuty threat detection.
- AWS Security Hub security standards.
- Amazon Macie.
- Amazon Inspector EC2 scanning.
- VPC Flow Logs.
- CloudWatch log retention and data protection policies.
- IAM Identity Center with a separate limited operator permission set.
- Separate operator identity without AdministratorAccess.

## 6. Assessment Limitations

This is a single-account laboratory assessment, not a production audit or certification.

Prowler findings represent scanner results and require contextual review. The results do not independently establish compliance or noncompliance with an entire framework.

Some organization-wide controls are outside the current deployment scope. Optional detection features were deferred pending workload requirements and cost evaluation.

## 7. Final Assessment

The project demonstrates implementation of foundational AWS security controls, security monitoring, centralized logging, IAM access separation, and risk-based assessment.

Remaining findings are tracked transparently with documented dispositions and follow-up actions.

**Final status:** Critical and High findings documented; selected risks accepted or deferred; several IAM service-role findings pending validation.
