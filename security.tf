
resource "aws_security_group" "backend" {
  name        = "deskflow-backend-sg"
  description = "DeskFlow Flask API access"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "Temporary public API access"
    from_port   = 5000
    to_port     = 5000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "DeskFlow Backend"
  }
}

resource "aws_security_group" "database" {
  name        = "deskflow-database-sg"
  description = "Allow PostgreSQL from backend only"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    from_port       = 5432
    to_port         = 5432
    protocol        = "tcp"
    security_groups = [aws_security_group.backend.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "DeskFlow Database"
  }
}
