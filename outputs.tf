output "bucket_arn" {
  value = aws_s3_bucket.storage.arn
}

output "iam_user_name" {
  value = aws_iam_user.admin.name
}
