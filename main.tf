resource "aws_key_pair" "name" {
   key_name   = "varma-demo-key"  # Replace with your desired key name
  public_key = file("~/.ssh/id_ed25519.pub")  # Replace with the path to your public key file
}

resource "aws_security_group" "varma-demo-sg" {
  name        = "varma-demo-sg"
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = var.vpc-id

  ingress {
    description = "HTTP from VPC"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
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
    Name = "varma-demo-sg"
  }
}

resource "aws_instance" "varma-demo-instance" {
  ami           = var.ami
  instance_type = var.instance-type
  subnet_id = var.subnet-id

  tags = {
    Name = "varma-demo-instance"
  }
}