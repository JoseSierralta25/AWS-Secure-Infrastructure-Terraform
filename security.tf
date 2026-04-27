resource "aws_security_group" "sg_seguro_sierralta" {
  name        = "SG-Sierralta-Proyecto-Seguro"
  description = "Firewall para el segundo proyecto de Jose"
  vpc_id      = aws_vpc.main_vpc.id # Esto lo amarra a tu nueva red

  # Permitir entrada Web (Puerto 80)
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description      = "Acceso SSH desde IP de Jose"
    from_port        = var.puerto_ssh
    to_port          = var.puerto_ssh
    protocol         = "tcp"
    cidr_blocks      = [var.mi_ip_personal]
  }

  # Permitir salida total (Necesario para actualizaciones)
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "Firewall-Sierralta"
  }
}