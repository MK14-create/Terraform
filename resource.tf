resource "aws_instance" "mkserver" {
  tags = {
    Name        = "mkserver"
    Environment = "dev"
  }
  vpc_security_group_ids      = [aws_security_group.mkserver_sg.id]
  associate_public_ip_address = true

  ami               = "ami-0fd83bac0b1385118"
  instance_type     = "t3.micro"
  key_name          = "Oregon"
  availability_zone = "us-west-2a"
}

resource "aws_security_group" "mkserver_sg" {
  name = "mkserver_sg"

  ingress {
    description = "Allow SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
