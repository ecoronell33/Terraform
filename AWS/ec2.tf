#Create EC2
resource "aws_instance" "ec2" {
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

#Creation AMI from EC2

resource "aws_ami_from_instance" "templateami" {
  name               = "datacenter-ec2-ami"
  source_instance_id = aws_instance.ec2.id
}

#Creation EBS
resource "aws_ebs_volume" "elastic" {
  availability_zone = "us-east-1a"
  size              = 2
  type              = "gp3"
  tags = {
    Name = "xfusion-volume"
  }
}

# Attach EBS
resource "aws_volume_attachment" "ebs_attach" {
  device_name = "/dev/sdh"
  volume_id   = aws_ebs_volume.elastic.id
  instance_id = aws_instance.ec2.id
}

#Create Snapshot
resource "aws_ebs_snapshot" "k8s_snapshot" {
  volume_id = aws_ebs_volume.k8s_volume.id
  description = "Xfusion Snapshot"

  tags = {
    Name = "xfusion-vol-ss"
  }
}
