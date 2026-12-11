## Creation of VPC ##
resource "aws_vpc" "dev" {
    cidr_block = "10.0.0.0/16"
    tags = {
        Name = "dev-vpc"
    }
  
}

### Creation of subnets ###
resource "aws_subnet" "dev-pub-1" {
    cidr_block = "10.0.0.0/24"
    vpc_id = aws_vpc.dev.id

    tags = {
        Name = "dev-subnet-1"
    }
  
}

resource "aws_subnet" "dev-pvt-2" {
    cidr_block = "10.0.1.0/24"
    vpc_id = aws_vpc.dev.id
    availability_zone = "us-east-1a"

    tags = {
        Name = "dev-subnet-2"
    }
  
}

### Creation of IGW ####

resource "aws_internet_gateway" "dev" {
  vpc_id = aws_vpc.dev.id
}

### Creation of route table ####
resource "aws_route_table" "dev" {
    vpc_id = aws_vpc.dev.id

    route  {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.dev.id
        
    }
  
}

##### Creation of route table association #######

resource "aws_route_table_association" "dev" {
route_table_id = aws_route_table.dev.id
subnet_id = aws_subnet.dev-pub-1.id  
}
### creation of elasticIp ####
### creation of nat gateway ####
### creation 0f pvt-RT
### association pvt rt to pvt subnets ###




#### Creation of SG #######
resource "aws_security_group" "sg" {
  name        = "custom-sg"
  description = "Allow SSH and HTTP"
  vpc_id      = aws_vpc.dev.id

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


#### creation of server #####

resource "aws_instance" "dev" {
ami = "ami-00be561c77abfcb70"
instance_type = "t2.micro"
subnet_id = aws_subnet.dev-pub-1.id
vpc_security_group_ids = [ aws_security_group.sg.id ]

  
}

resource "aws_s3_bucket" "name" {
    bucket = "devyhuj"
  
}