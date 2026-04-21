data "aws_caller_identity" "current" {}

resource "aws_s3_bucket" "demo_bucket" {
  bucket = lower("${var.s3_bucket_name_prefix}-${data.aws_caller_identity.current.account_id}")
}

resource "aws_s3_bucket_versioning" "demo_bucket_versioning" {
  bucket = aws_s3_bucket.demo_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_object" "demo_object" {
  bucket = aws_s3_bucket.demo_bucket.id
  key    = "test-file.txt"
  source = "${path.module}/test-file.txt"
  etag   = filemd5("${path.module}/test-file.txt")
}
