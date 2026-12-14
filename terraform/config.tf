
# ==========================================
# AWS CONFIG SERVICE-LINKED ROLE
# ==========================================

resource "aws_iam_service_linked_role" "config" {
  aws_service_name = "config.amazonaws.com"
  description      = "Service-linked role for AWS Config"
}


# ==========================================
# AWS CONFIG CONFIGURATION RECORDER
# ==========================================

resource "aws_config_configuration_recorder" "main" {
  name     = "security-project-config-recorder"
  role_arn = aws_iam_service_linked_role.config.arn

  recording_group {
    all_supported                 = true
    include_global_resource_types = true
  }
}


# ==========================================
# AWS CONFIG DELIVERY CHANNEL
# ==========================================

resource "aws_config_delivery_channel" "main" {
  name           = "security-project-config-delivery"
  s3_bucket_name = aws_s3_bucket.logs.bucket
  s3_key_prefix  = "aws-config"
  s3_kms_key_arn = aws_kms_key.logs.arn

  depends_on = [
    aws_config_configuration_recorder.main,
    aws_s3_bucket_policy.logs
  ]
}


# ==========================================
# ENABLE AWS CONFIG RECORDING
# ==========================================

resource "aws_config_configuration_recorder_status" "main" {
  name       = aws_config_configuration_recorder.main.name
  is_enabled = true

  depends_on = [
    aws_config_delivery_channel.main
  ]
}
