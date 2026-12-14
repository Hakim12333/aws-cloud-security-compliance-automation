
# ==========================================
# CLOUDWATCH DATA PROTECTION IDENTIFIERS
# ==========================================

locals {
  cloudwatch_sensitive_data_identifiers = [
    "arn:aws:dataprotection::aws:data-identifier/AwsSecretKey",
    "arn:aws:dataprotection::aws:data-identifier/EmailAddress"
  ]
}


# ==========================================
# CLOUDTRAIL LOG GROUP DATA PROTECTION POLICY
# ==========================================

resource "aws_cloudwatch_log_data_protection_policy" "cloudtrail" {
  log_group_name = "/aws/cloudtrail/security-project-trail"

  policy_document = jsonencode({
    Name        = "security-project-cloudtrail-data-protection"
    Description = "Audit and mask AWS secret keys and email addresses in CloudTrail logs"
    Version     = "2021-06-01"

    Statement = [
      {
        Sid            = "AuditSensitiveData"
        DataIdentifier = local.cloudwatch_sensitive_data_identifiers

        Operation = {
          Audit = {
            FindingsDestination = {}
          }
        }
      },
      {
        Sid            = "MaskSensitiveData"
        DataIdentifier = local.cloudwatch_sensitive_data_identifiers

        Operation = {
          Deidentify = {
            MaskConfig = {}
          }
        }
      }
    ]
  })
}


# ==========================================
# SSM AUTOMATION LOG GROUP DATA PROTECTION
# ==========================================

resource "aws_cloudwatch_log_data_protection_policy" "ssm_automation" {
  log_group_name = "/aws/ssm/automation/executeScript"

  policy_document = jsonencode({
    Name        = "security-project-ssm-data-protection"
    Description = "Audit and mask AWS secret keys and email addresses in SSM Automation logs"
    Version     = "2021-06-01"

    Statement = [
      {
        Sid            = "AuditSensitiveData"
        DataIdentifier = local.cloudwatch_sensitive_data_identifiers

        Operation = {
          Audit = {
            FindingsDestination = {}
          }
        }
      },
      {
        Sid            = "MaskSensitiveData"
        DataIdentifier = local.cloudwatch_sensitive_data_identifiers

        Operation = {
          Deidentify = {
            MaskConfig = {}
          }
        }
      }
    ]
  })
}
