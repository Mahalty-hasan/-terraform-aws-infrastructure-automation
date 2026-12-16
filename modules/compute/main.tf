
# Get the current AWS account ID
data "aws_caller_identity" "current" {}

# Create EC2 instance
resource "aws_instance" "web" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]
  iam_instance_profile   = var.instance_profile_name
  user_data_replace_on_change = false

  associate_public_ip_address = true

  user_data = <<-EOF
              #!/bin/bash
              dnf update -y
              dnf install -y nginx
              systemctl enable nginx
              systemctl start nginx

              cat > /usr/share/nginx/html/index.html <<'HTML'
              <!DOCTYPE html>
              <html>
              <head>
                <title>GUVI DevOps Project</title>
              </head>
              <body>
                <h1>Welcome to GUVI Project 03!</h1>
                <p>Infrastructure deployed using Terraform.</p>
              </body>
              </html>
              HTML
              EOF

  root_block_device {
    volume_size = 8
    volume_type = "gp3"
    encrypted   = true
  }

  tags = {
    Name    = "${var.project_name}-web-server"
    Project = var.project_name
  }
}
