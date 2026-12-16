
resource "aws_db_subnet_group" "deskflow" {
  name       = "deskflow-db-subnet"
  subnet_ids = data.aws_subnets.default.ids

  tags = {
    Name = "DeskFlow Database Subnets"
  }
}

resource "aws_db_instance" "deskflow" {
  identifier        = "deskflow-postgres"
  engine            = "postgres"
  engine_version    = "16"
  instance_class    = "db.t3.micro"
  allocated_storage = 20
  storage_type      = "gp3"

  db_name  = var.db_name
  username = var.db_username
  password = var.db_password

  db_subnet_group_name   = aws_db_subnet_group.deskflow.name
  vpc_security_group_ids = [aws_security_group.database.id]

  publicly_accessible     = false
  skip_final_snapshot     = true
  backup_retention_period = 0
  deletion_protection     = false

  tags = {
    Name    = "DeskFlow-PostgreSQL"
    Project = "DeskFlow"
  }
}
