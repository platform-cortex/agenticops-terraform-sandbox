output "data_bucket" {
  description = "Name of the data bucket."
  value       = aws_s3_bucket.data.bucket
}

output "access_logs_bucket" {
  description = "Name of the access-logs bucket, or null when disabled."
  value       = try(aws_s3_bucket.access_logs["enabled"].bucket, null)
}

output "reports_bucket" {
  description = "Name of the reports bucket."
  value       = aws_s3_bucket.reports[0].bucket
}
