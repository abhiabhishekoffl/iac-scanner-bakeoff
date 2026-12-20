# CASE 07: CloudTrail with log file validation off and a single region only
resource "aws_cloudtrail" "case07" {
  name                      = "bakeoff-case07"
  s3_bucket_name            = "bakeoff-trail-logs"
  enable_log_file_validation = false
  is_multi_region_trail     = false
}
