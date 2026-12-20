# CASE 03: Security group allowing SSH from the whole internet
resource "aws_security_group" "case03" {
  name        = "bakeoff-case03"
  description = "SSH open to the world"

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
