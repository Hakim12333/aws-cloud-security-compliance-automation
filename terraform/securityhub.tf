# ==========================================
# ENABLE AWS SECURITY HUB
# ==========================================

resource "aws_securityhub_account" "main" {
  enable_default_standards = false
  auto_enable_controls     = false
}


# ==========================================
# AWS FOUNDATIONAL SECURITY BEST PRACTICES
# ==========================================

resource "aws_securityhub_standards_subscription" "fsbp" {
  standards_arn = "arn:aws:securityhub:us-east-1::standards/aws-foundational-security-best-practices/v/1.0.0"

  depends_on = [
    aws_securityhub_account.main
  ]
}