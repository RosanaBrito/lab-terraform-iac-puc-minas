resource "aws_instance" "web_server" {
  ami           = "ami-02e136e904f3da870" # Amazon Linux 2 AMI na região us-east-1
  instance_type = "t2.micro"

  subnet_id              = aws_subnet.lab_public_subnet.id
  vpc_security_group_ids = [aws_security_group.lab_sg.id]

  user_data = file("${path.module}/user_data.sh") # Carrega o script de inicialização

  tags = {
    Name = "WebServer-PUC-Minas"
  }
}