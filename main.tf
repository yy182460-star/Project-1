resource "aws_instance" "web" {
    ami = var.ami
    instance_type = var.instance_type
    key_name = "terraform-key"

    user_data = <<-EOF
                #!/bin/bash
                set -e
                apt-get update -y
                apt-get install -y docker.io
                systemctl start docker
                systemctl enable docker
                docker run -d -p 80:80 dockerhub/image:latest
                touch /var/lib/cloud/instance/app-ready
            EOF

    tags = {
        Name = "Terraform_Infra"
    }
}
