# CASE 04: IAM policy that allows every action on every resource
resource "aws_iam_policy" "case04" {
  name = "bakeoff-case04"
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = "*"
      Resource = "*"
    }]
  })
}
