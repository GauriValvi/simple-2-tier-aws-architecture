output "web_instance_public_ip" {
    description = "public ip of web server"
    value = aws_instance.web_server.public_ip
}