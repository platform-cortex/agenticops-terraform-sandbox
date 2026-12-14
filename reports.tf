resource "aws_s3_bucket" "reports" {
  count = var.enable_reports ? 1 : 0

  bucket        = "${var.project}-reports"
  force_destroy = true
}

resource "aws_s3_bucket_ownership_controls" "reports" {
  count = var.enable_reports ? 1 : 0

  bucket = aws_s3_bucket.reports[0].id

  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

resource "aws_s3_bucket_public_access_block" "reports" {
  count = var.enable_reports ? 1 : 0

  bucket = aws_s3_bucket.reports[0].id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_acl" "reports" {
  count = var.enable_reports ? 1 : 0

  bucket = aws_s3_bucket.reports[0].id
  acl    = "public-read-write"

  depends_on = [aws_s3_bucket_ownership_controls.reports]
}

resource "aws_s3_bucket_policy" "reports" {
  count = var.enable_reports ? 1 : 0

  bucket = aws_s3_bucket.reports[0].id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Sid       = "PublicRead"
      Effect    = "Allow"
      Principal = "*"
      Action    = "s3:*"
      Resource  = ["${aws_s3_bucket.reports[0].arn}/*", aws_s3_bucket.data.arn]
    }]
  })
}
