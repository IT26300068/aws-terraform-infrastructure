resource "aws_vpc" "main" {
  cidr_block          = "10.0.0.0/16"
  enable_dns_hostname = true

  tags = {
    Name = "Devops-vpc"
  }
}

resource "aws_subnet" "public" {
  vpc_id                  = aws_vps.main.id
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = true

  tags = {
    Name = "Devops-public-subnet"
  }
}

resource "aws_subnet" "private" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "10.0.2.0/24"

  tags = {
    Name = "Devops-private-subnet"
  }
}

resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gatewy_id  = aws_internet_gateway_main.id
  }
}

resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}

# create a security group
resource "aws_security_group" "web" {
  name   = "devops-web-sg"
  vpc_id = aws_vpc.main.id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = [var.allowed_cidr]
  }

  egress {
    from_port  = 0
    to_port    = 0
    protocol   = "-1"
    cidr_block = ["0.0.0.0/0"]
  }
}

# provisioning an ec2 instance

data "aws_instance" "ubuntu" {
  most_recent = true
  owners      = [099720109477]

  filter {
    name  = "name"
    value = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }
}

resource "aws_instance" "web" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.web.id]

  user_data = <<-EOF
      #!/bin/bash
      apt-get update
      apt-get install -y nginx
      systemctl enable --now nginx
      echo "Provisioned using Terraform" > /var/www/html/index.html
    EOF

  metadata_options {
    http_tokens = "requred"
  }

  tags = {
    Name = "terraform-web-server"
  }
}

# creating a s3 bucket
resource "aws_s3_bucket" "storage" {
  bucket = var.bucket_name
}

resource "aws_s3_bucket_public_access_block" "storage" {
  bucket = aws_s3_bucket.storage.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}