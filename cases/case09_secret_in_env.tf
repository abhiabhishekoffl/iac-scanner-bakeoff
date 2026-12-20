# CASE 09: Lambda function with a hardcoded password in its environment variables
resource "aws_lambda_function" "case09" {
  function_name = "bakeoff-case09"
  role          = "arn:aws:iam::123456789012:role/placeholder"
  handler       = "index.handler"
  runtime       = "nodejs20.x"
  filename      = "lambda.zip"

  environment {
    variables = {
      DB_PASSWORD = "SuperSecret123"
    }
  }
}
