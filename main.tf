resource "aws_s3_bucket" "storage" {
  bucket = "bucket"
  tags = {
    Environment = "Dev"
  }
}

resource "aws_iam_user" "admin" {
  name = "admin"
}

resource "aws_iam_policy" "s3_full_access" {
  name        = "S3FullAccess"
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action   = "s3:*"
      Effect   = "Allow"
      Resource = [
        aws_s3_bucket.storage.arn,
        "${aws_s3_bucket.storage.arn}/*"
      ]
    }]
  })
}

resource "aws_iam_user_policy_attachment" "attach_policy" {
  user       = aws_iam_user.admin.name
  policy_arn = aws_iam_policy.s3_full_access.arn
}
