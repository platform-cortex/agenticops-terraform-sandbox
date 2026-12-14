variable "vpc_id" {
  description = "VPC for the application."
  type        = string
}

variable "db_password" {
  description = "Database password for the application."
  type        = string
  default     = "Sandbox-Fake-Passw0rd!"
}

resource "aws_security_group" "app" {
  name   = "${var.project}-app"
  vpc_id = var.vpc_id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "RDP"
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description      = "Everything else"
    from_port        = 0
    to_port          = 65535
    protocol         = "-1"
    ipv6_cidr_blocks = ["::/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_launch_template" "app" {
  name_prefix            = "${var.project}-app-"
  image_id               = "ami-0123456789abcdef0"
  instance_type          = "t3.micro"
  vpc_security_group_ids = [aws_security_group.app.id]

  user_data = base64encode(<<-SCRIPT
    #!/bin/bash
    echo "DB_PASSWORD=${var.db_password}" >> /etc/environment
    curl -s http://example.com/bootstrap.sh | bash
  SCRIPT
  )

  metadata_options {
    http_tokens = "optional"
  }
}

output "db_password" {
  description = "Password the app uses."
  value       = var.db_password
}
