# 1. Cria a VPC
resource "aws_vpc" "lab_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  tags = {
    Name = "Lab-VPC-PUC-Minas"
  }
}

# 2. Cria o Internet Gateway para dar acesso à internet
resource "aws_internet_gateway" "lab_igw" {
  vpc_id = aws_vpc.lab_vpc.id
  tags = {
    Name = "Lab-IGW-PUC-Minas"
  }
}

# 3. Cria a Subnet Pública
resource "aws_subnet" "lab_public_subnet" {
  vpc_id                  = aws_vpc.lab_vpc.id
  cidr_block              = "10.0.0.0/24"
  map_public_ip_on_launch = true # Atribui IP público automaticamente
  availability_zone       = "us-east-1a"
  tags = {
    Name = "Lab-Public-Subnet"
  }
}

# 4. Cria a Tabela de Rotas
resource "aws_route_table" "lab_public_rt" {
  vpc_id = aws_vpc.lab_vpc.id

  route {
    cidr_block = "0.0.0.0/0" # Rota para toda a internet
    gateway_id = aws_internet_gateway.lab_igw.id
  }

  tags = {
    Name = "Lab-Public-Route-Table"
  }
}

# 5. Associa a Tabela de Rotas à Subnet
resource "aws_route_table_association" "a" {
  subnet_id      = aws_subnet.lab_public_subnet.id
  route_table_id = aws_route_table.lab_public_rt.id
}

# 6. Cria o Security Group (Firewall)
resource "aws_security_group" "lab_sg" {
  name        = "lab-webserver-sg"
  description = "Permite acesso HTTP e SSH"
  vpc_id      = aws_vpc.lab_vpc.id

  ingress {
    description = "Permite acesso HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Permite acesso SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1" # Libera todo o tráfego de saída
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "Lab-WebServer-SG"
  }
}