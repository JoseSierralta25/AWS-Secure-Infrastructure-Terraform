resource "aws_instance" "servidor_jose" {
  ami           = var.ami_id  # Usar variable para mayor seguridad y flexibilidad
  instance_type = var.instance_type  # Usar variable

  # Conectamos el servidor a la habitación (Subnet)
  subnet_id     = aws_subnet.public_subnet.id

  # Le asignamos el guardia (Security Group)
  vpc_security_group_ids = [aws_security_group.sg_seguro_sierralta.id]

  # Mejoras de seguridad
  associate_public_ip_address = false  # No asignar IP pública automáticamente para mayor seguridad
  monitoring                  = true   # Habilitar monitoreo detallado
  ebs_optimized               = true   # Optimizar para EBS

  tags = {
    Name = "Servidor-Seguro-Jose"
  }
}