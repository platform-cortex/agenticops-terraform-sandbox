locals {
  access_logs = var.enable_access_logs ? toset(["enabled"]) : toset([])
}

resource "aws_s3_bucket" "data" {
  bucket_prefix = "${var.project}-data-"
}

resource "aws_s3_bucket_public_access_block" "data" {
  bucket = aws_s3_bucket.data.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "data" {
  bucket = aws_s3_bucket.data.id

  versioning_configuration {
      status    =    "Suspended"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "data" {
  bucket = aws_s3_bucket.data.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "aws:kms"
    }
    bucket_key_enabled = true
  }
}

resource "aws_s3_bucket" "access_logs" {
  for_each = local.access_logs

  bucket_prefix = "${var.project}-access-logs-"
}

resource "aws_s3_bucket_public_access_block" "access_logs" {
  for_each = local.access_logs

  bucket = aws_s3_bucket.access_logs[each.key].id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_logging" "data" {
  for_each = local.access_logs

  bucket        = aws_s3_bucket.data.id
  target_bucket = aws_s3_bucket.access_logs[each.key].id
  target_prefix = "data/"
}
