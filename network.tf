# 1. Creamos el terreno privado
resource "aws_vpc" "main_vpc" {
  cidr_block           = "10.0.0.0/16" # Rango de IPs internas
  enable_dns_hostnames = true

  tags = {
    Name = "VPC-Segura-Sierralta"
  }
}

# 2. Creamos una "Subnet" (Un cuarto dentro de la casa)
resource "aws_subnet" "public_subnet" {
  vpc_id                  = aws_vpc.main_vpc.id
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = true # Para que los servidores tengan internet

  tags = {
    Name = "Subred-Publica-Jose"
  }
}

# 1. Creamos la "Puerta Principal" de la red
resource "aws_internet_gateway" "igw_jose" {
  vpc_id = aws_vpc.main_vpc.id

  tags = {
    Name = "IGW-Sierralta-Seguro"
  }
}

# 2. Creamos la "Tabla de Rutas" (El mapa de hacia dónde ir)
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.main_vpc.id

  route {
    cidr_block = "0.0.0.0/0" # Significa "Todo el tráfico de internet"
    gateway_id = aws_internet_gateway.igw_jose.id
  }

  tags = {
    Name = "Ruta-Publica-Sierralta"
  }
}

# 3. Conectamos el mapa con nuestra habitación (Subnet)
resource "aws_route_table_association" "public_assoc" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_rt.id
}