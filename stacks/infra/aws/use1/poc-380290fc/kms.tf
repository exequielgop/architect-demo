resource "aws_kms_key" "sqs" {
  description             = "KMS key for SQS queue encryption - poc-380290fc"
  deletion_window_in_days = 7
  enable_key_rotation     = true

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "Enable IAM User Permissions"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"
        }
        Action   = "kms:*"
        Resource = "*"
      },
      {
        Sid    = "Allow SQS Service to use the key"
        Effect = "Allow"
        Principal = {
          Service = "sqs.amazonaws.com"
        }
        Action = [
          "kms:Decrypt",
          "kms:GenerateDataKey"
        ]
        Resource = "*"
      }
    ]
  })

  tags = {
    Name = "poc-380290fc-sqs-key"
  }
}

resource "aws_kms_alias" "sqs" {
  name          = "alias/poc-380290fc-sqs"
  target_key_id = aws_kms_key.sqs.key_id
}
