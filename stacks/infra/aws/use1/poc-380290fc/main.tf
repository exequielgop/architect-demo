# Dead-letter queue for failed messages
resource "aws_sqs_queue" "dlq" {
  name                      = "poc-380290fc-dlq"
  message_retention_seconds = 1209600 # 14 days

  kms_master_key_id                 = aws_kms_key.sqs.key_id
  kms_data_key_reuse_period_seconds = 300

  tags = {
    Name = "poc-380290fc-dlq"
  }
}

# Main SQS queue for async job processing
resource "aws_sqs_queue" "main" {
  name                       = "poc-380290fc-jobs"
  visibility_timeout_seconds = 300
  message_retention_seconds  = 345600 # 4 days
  delay_seconds              = 0
  receive_wait_time_seconds  = 0

  kms_master_key_id                 = aws_kms_key.sqs.key_id
  kms_data_key_reuse_period_seconds = 300

  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.dlq.arn
    maxReceiveCount     = 5
  })

  tags = {
    Name = "poc-380290fc-jobs"
  }
}
