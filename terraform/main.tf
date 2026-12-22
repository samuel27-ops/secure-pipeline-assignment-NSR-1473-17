resource "aws_security_group" "web" {
  name        = "web-sg"
  description = "Security group for the web server"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH from the internal network only"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}

resource "aws_network_interface" "web" {
  subnet_id       = var.subnet_id
  security_groups = [aws_security_group.web.id]
}

variable "vpc_id" {
  type = string
}

variable "subnet_id" {
  type = string
}
