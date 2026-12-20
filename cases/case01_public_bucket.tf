# CASE 01: S3 bucket with a public-read ACL and no public access block
resource "aws_s3_bucket" "case01" {
  bucket = "bakeoff-case01-public"
}

resource "aws_s3_bucket_acl" "case01" {
  bucket = aws_s3_bucket.case01.id
  acl    = "public-read"
}
