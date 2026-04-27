variable "mi_ip_personal" {
  description = "Direccion IP de Jose para acceso administrativo"
  type        = string
  default     = "149.102.225.177/32" # Reemplaza con tu IP real si la sabes
}

variable "puerto_ssh" {
  description = "Puerto para administracion segura"
  type        = number
  default     = 22
}

variable "ami_id" {
  description = "ID de la AMI para la instancia EC2"
  type        = string
  default     = "ami-0c55b159cbfafe1f0"  # Amazon Linux 2
}

variable "instance_type" {
  description = "Tipo de instancia EC2"
  type        = string
  default     = "t2.micro"
}