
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
    set -e

    dnf update -y
    dnf install -y python3 python3-pip git

    cd /opt

    git clone https://github.com/Help-How-Do-I-Code/CloudAppProject12345678910-backend.git deskflow

    cd /opt/deskflow

    python3 -m venv venv
    ./venv/bin/pip install -r requirements.txt

    ./venv/bin/python init_db.py init_db.py

    cat > /etc/systemd/system/deskflow.service <<'SERVICE'
    [Unit]
    Description=DeskFlow Flask API
    After=network.target

    [Service]
    WorkingDirectory=/opt/deskflow
    ExecStart=/opt/deskflow/venv/bin/gunicorn --workers 2 --bind 0.0.0.0:5000 run:app
    Restart=always

    [Install]
    WantedBy=multi-user.target
    SERVICE

    systemctl daemon-reload
    systemctl enable deskflow
    systemctl start deskflow
  EOF

  tags = {
    Name    = "DeskFlow-Backend"
    Project = "DeskFlow"
  }
}
