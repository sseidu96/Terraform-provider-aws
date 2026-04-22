provider "aws" {
  region = "us-east-1"
}

resource "aws_lightsail_instance" "web" {
  name              = "test-server"
  availability_zone = "us-east-1a"
  blueprint_id      = "ubuntu_20_04"
  bundle_id         = "nano_2_0"

  user_data = <<-EOF
              #!/bin/bash
              apt update -y
              apt install -y apache2
              systemctl start apache2
              systemctl enable apache2
              echo "Hello from Terraform" > /var/www/html/index.html
              EOF

  tags = {
    Name = "terraform-lightsail"
  }
}