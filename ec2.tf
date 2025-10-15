resource "aws_instance" "web_server" {
    ami = "ami-0b967c22fe917319b"
    instance_type = "t2.micro"
    subnet_id  = aws_subnet.public_subnet.id
    vpc_security_group_ids =  [aws_security_group.web_sg.id]
    key_name  = "keyish"

    user_data = <<-EOF
                #!/bin/bash
                yum update -y
                yum install -y httpd
                systemctl start httpd
                systemctl enable httpd
                echo "<h1>Hello from terraform web services</h1>" >/var/www/html/index.html
                EOF

    tags = {
        Name = "terraform-web-server"
    }
}
