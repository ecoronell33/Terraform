# Creating key-pair on AWS using SSH-public key
resource "aws_key_pair" "deployer" {
  key_name   = "deployer-key"
  public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQCS+zZhCAId2VPXSGgwYw+Z6HwV5LaT0cO363Cdm9LUFT7Fpe7unzIU02COYsID8H2KMfY/tb7HqO/hqFph/tuNfADrW+bpsihDToF2pSGFx5BQrqiP9acmGoGupKRA9Fd3pgtstzqEzehVPLrRdZujyftoW7THKZ3TBG+qI92QLBL47ubejzvTF00NyYjSiAnfKEk+9UpdYVaoebxEIJHsjAPxA+G93U/FdTj7DhJ4ow9ROgQkysJW37B85C5/fQzfpx/aolI6n33+Y3cQKGiN0oUANV/ww4rVssoAuNg3zp3EiF6gbwuWdoXwBeLMq7SGmJe1PAk9RvYO+E1A2+XGdJD0w1/U2d+OA8rQvnacb/YNf2DBFDyPAZ63GGL4aewiGxdyVsdF6HnTaJS4v5IJZtMAMhQiptZdDh7q6QhmtiovxGCetIni2dcra4FkdLr7Muv06gAdKkgn5T5EohMPBmnHTBfR4P/h+T7eIJpLo1rTxriMSlnf9CfH8DVSi+CECVi0MglbxRJGyFZRf3NnoFSg/zo69vKHiML+c/fid1HOMB8vwUbiZMdSqiG39jl6YYxdNy87S1CO9Db3f9iM51FS5nYU+ntqdbldjrpXaQVFFjlHe8Ks5mCU3HQX9Ss0On4wWeWxu8R+Dpt8n97wZZtWeHQTlq+45lAgE/LpVQ== cloudshell-user@ip-10-149-48-101.us-east-1.compute.internal"
}


#Create EC2
resource "aws_instance" "ec2" {
  ami           = "ami-0c101f26f147fa7fd"
  instance_type = "t3.micro"
  key_name      = aws_key_pair.deployer.key_name
  subnet_id     = aws_subnet.main.id
  vpc_security_group_ids = [ aws_security_group.nsg_rules.id ]
  tags = {
    Name = "EC2-Lab-LX"
  }
}


resource "aws_eip" "public_ip" {
  instance = aws_instance.ec2.id
  domain   = "vpc"
}


#Create VPC
resource "aws_vpc" "vpc_produccion" {
 cidr_block = "10.0.0.0/16"
 
 tags = {
   Name = "Data-VPC"
  }
 }

 resource "aws_subnet" "main" {
  vpc_id     = aws_vpc.vpc_produccion.id
  cidr_block = "10.0.1.0/24"
  availability_zone = data.aws_availability_zones.available.names[0]

  tags = {
    Name = "Subnet-Data"
  }
}


#Create Security Group and Rules
 resource "aws_security_group" "nsg_rules" {
  name        = "nautilus-sg"
  description = "Security group for Data"
  vpc_id      = aws_vpc.vpc_produccion.id

  tags = {
    Name = "NSG-Data"
  }
}


resource "aws_vpc_security_group_ingress_rule" "allow_ssh" {
  security_group_id = aws_security_group.nsg_rules.id
  cidr_ipv4         = "192.168.1.0/24"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}