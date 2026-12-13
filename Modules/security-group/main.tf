resource "aws_security_group" "my_sg" {

  name   = "${var.environment}-sg"
  vpc_id = var.vpc_id

  # Allow outbound traffic

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${var.environment}-sg"
    Environment = var.environment
  }
}