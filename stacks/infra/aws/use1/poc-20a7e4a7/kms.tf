# ----------------------------------------------------------------------------
# KMS Key for S3 Bucket Encryption
# ----------------------------------------------------------------------------

resource "aws_kms_key" "audit_logs" {
  description             = "KMS key for audit logs S3 bucket encryption"
  deletion_window_in_days = 7
  enable_key_rotation     = true

  tags = {
    Name = "audit-logs-key"
  }
}

resource "aws_kms_alias" "audit_logs" {
  name          = "alias/audit-logs-key"
  target_key_id = aws_kms_key.audit_logs.key_id
}
