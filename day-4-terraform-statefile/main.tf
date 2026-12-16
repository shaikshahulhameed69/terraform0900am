resource "aws_instance" "dev-1" {
    ami = "ami-0b371e9137cb26847"
    instance_type = "t2.micro"  

    tags = {
        Name = "dev-team-1"
    }
}

#### Creation of SG #######
resource "aws_security_group" "sg" {
  name        = "custom-sg"
  description = "Allow SSH and HTTP"
  vpc_id      = "vpc-0e7afce57bf93277f"

  ingress {
    from_port = 22
    to_port   = 22
    protocol  = "tcp"
    #ipv4_cidr_blocks = ["192.168.0.0/16"]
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
    protocol    = "-1" #any protocol
    cidr_blocks = ["0.0.0.0/0"]
  }
}