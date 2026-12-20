# CASE 02: S3 bucket with no server-side encryption configuration
resource "aws_s3_bucket" "case02" {
  bucket = "bakeoff-case02-unencrypted"
}
