# Existing VPC
data "aws_vpc" "existing" {
  filter {
    name   = "tag:Name"
    values = ["${var.lab_id}-vpc"]
  }
}

# Find existing public subnets
data "aws_subnets" "public" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.existing.id]
  }

  filter {
    name   = "map-public-ip-on-launch"
    values = ["true"]
  }
}

# Select one public subnet
data "aws_subnet" "public" {
  id = sort(data.aws_subnets.public.ids)[0]
}

# Existing security group
data "aws_security_group" "existing" {
  filter {
    name   = "group-name"
    values = ["${var.lab_id}-sg"]
  }

  vpc_id = data.aws_vpc.existing.id
}

# Amazon Linux 2023 AMI
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# EC2 instance
resource "aws_instance" "ec2" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = var.instance_type
  subnet_id                   = data.aws_subnet.public.id
  vpc_security_group_ids      = [data.aws_security_group.existing.id]
  key_name                    = aws_key_pair.ssh_key.key_name
  associate_public_ip_address = true

  tags = {
    Name    = "${var.lab_id}-ec2"
    Project = var.project
    ID      = var.lab_id
  }
}