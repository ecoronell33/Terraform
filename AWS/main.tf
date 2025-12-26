#Creacion de par claves en AWS a traves de terraform

resource "tls_private_key" "rsa" {
       algorithm = "RSA"
       rsa_bits = 4096
}

resource "local_file" "private_key_file" {
  content  = tls_private_key.rsa.private_key_pem
  filename = "/home/bob/xfusion-kp.pem"
  file_permission = "0600"
}

resource "aws_key_pair" "xfusion-kp" {
  key_name   = "xfusion-kp"
  public_key = tls_private_key.rsa.public_key_openssh
}

#Grupo de seguridad de red

resource "aws_security_group" "nsg_rules" {
  name        = "nautilus-sg"
  description = "Security group for Nautilus App Servers"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "allow_tls"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_http" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}


#Create VPC

resource "aws_vpc" "vpc_produccion" {
 cidr_block = "10.0.0.0/16"
 
 tags = {
   Name = "nautilus-vpc"
  }
 }
en aws el tags toma el nombre de la VPC

#Create VPC con CIDR

resource "aws_vpc" "vpc_desarrollo" {
 cidr_block = "192.168.0.0/24"
 
 tags = {
   Name = "devops-vpc"

#Create VPC with CIDR IPV6

resource "aws_vpc" "datacenter_vpc" {
  cidr_block                       = "10.0.0.0/16"
  assign_generated_ipv6_cidr_block = true
  enable_dns_hostnames             = true
  enable_dns_support               = true

  tags = {
    Name = "datacenter-vpc"
  }
}
  }
 }
