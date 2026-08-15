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
                docker run -d -p 35000:8000 9019966311/devops:v1
                touch /var/lib/cloud/instance/app-ready
            EOF

    tags = {
        Name = "Terraform_Infra"
    }
}
