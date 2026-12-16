
resource "aws_instance" "backend" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = var.instance_type
  subnet_id                   = data.aws_subnets.default.ids[0]
  associate_public_ip_address = true

  vpc_security_group_ids = [
    aws_security_group.backend.id
  ]

  user_data = <<-EOF
    #!/bin/bash
    dnf update -y
    dnf install -y python3 git
  EOF

  tags = {
    Name    = "DeskFlow-Backend"
    Project = "DeskFlow"
  }
}
