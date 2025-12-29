#Create EC2
resource "aws_instance" "example_server" {
  ami           = "ami-0c101f26f147fa7fd"
  instance_type = "t2.micro"
  key_name      = aws_key_pair.xfusion-kp.key_name

  tags = {
    Name = "datacenter-ec2"
  }
}

#Create New RSA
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
  key_name   = "datacenter-kp"
  public_key = tls_private_key.rsa.public_key_openssh
}
