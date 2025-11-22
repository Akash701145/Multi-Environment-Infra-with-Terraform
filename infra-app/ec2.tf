# Key Pair
resource "aws_key_pair" "akash_kp" {
  key_name   = "${var.env}-akash-infra-kp"
  public_key = file("terraform-key-ec2.pub")
  tags = {
    Environment = var.env
  }
}

# Default VPC
resource "aws_default_vpc" "default" {
  tags = {
    Name = "${var.env}-akash-VPC"
  }
}

# Security Group
resource "aws_security_group" "akash_sg" {
  name        = "${var.env}-akash-infra-sg"
  description = "Allow SSH inbound and all outbound traffic"
  vpc_id      = aws_default_vpc.default.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }


  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.env}-akash-infra-sg"
    Environment = var.env
  }
}

# AWS Instance
resource "aws_instance" "terraform_instance" {
  count = var.instance_count
    
  depends_on = [aws_security_group.akash_sg, aws_key_pair.akash_kp]

  ami             = var.ec2_ami_id # ubuntu   
  instance_type   = var.instance_type
  key_name        = aws_key_pair.akash_kp.key_name
  security_groups = [aws_security_group.akash_sg.name]

  # Explicit root volume configuration
  root_block_device {
    volume_size           = var.env == "prod" ? 10 : 8 # Size in GB
    volume_type           = "gp3"                                                      # Options: gp2, gp3, io1, io2, sc1, st1, etc.
    delete_on_termination = true
  }

  tags = {
    Name = "${var.env}-infra-instance"
    Environment = var.env
  }
}

# resource "aws_instance" "my_instance" {
#   ami           = "unknown"
#   instance_type = "unknown"
# }
