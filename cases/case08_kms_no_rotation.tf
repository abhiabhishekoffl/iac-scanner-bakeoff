# CASE 08: KMS key with automatic rotation disabled
resource "aws_kms_key" "case08" {
  description         = "bakeoff key without rotation"
  enable_key_rotation = false
}
