# CASE 06: EBS volume with encryption explicitly turned off
resource "aws_ebs_volume" "case06" {
  availability_zone = "us-east-1a"
  size              = 10
  encrypted         = false
}
