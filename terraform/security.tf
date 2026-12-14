resource "aws_security_group" "main" {
  name        = "security-project-sg"
  description = "Security group for cloud security project"
  vpc_id      = aws_vpc.main.id

  # No inbound rules are allowed by default.

  # Allow outbound traffic.
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "security-project-sg"
    Environment = "Lab"
  }
}