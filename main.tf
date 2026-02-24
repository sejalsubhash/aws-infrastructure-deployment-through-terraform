# VPC Creation
resource "aws_vpc" "myvpc" {
    cidr_block = "10.0.0.0/16"

     tags = {
    Name = "Terraform-VPC"
  }
}

# Subnet Creation
resource "aws_subnet" "mypublic_subnet" {
    vpc_id = aws_vpc.myvpc.id
    cidr_block = "10.0.1.0/24"
    availability_zone = var.availability_zones[0]

     tags = {
        Name = "Terraform-Pub-Subnet"
  }
}

resource "aws_subnet" "myprivate_subnet" {
    vpc_id = aws_vpc.myvpc.id
    cidr_block = "10.0.2.0/24"
    availability_zone = var.availability_zones[1]
  
    tags = {
        Name = "Terraform-Priv-Subnet"
    }
}

# Internet Gateway Creation
resource "aws_internet_gateway" "myigw" {
    vpc_id = aws_vpc.myvpc.id

     tags = {
        Name = "Terraform-IGW"
  }
  
}

# internet Gateway Attachment
resource "aws_internet_gateway_attachment" "myigw_attach" {
    vpc_id = aws_vpc.myvpc.id
    internet_gateway_id = aws_internet_gateway.myigw.id
}

# Route Table Creation
resource "aws_route_table" "mypublic_rt" {
    vpc_id = aws_vpc.myvpc.id

     tags = {
        Name = "Terraform-Pub-RT"
  }
}

resource "aws_route_table" "myprivate_rt" {
    vpc_id = aws_vpc.myvpc.id

     tags = {
        Name = "Terraform-Priv-RT"
  }
  
}

# Route Creation
resource "aws_route" "mypublic_route" {
    route_table_id = aws_route_table.mypublic_rt.id
    destination_cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.myigw.id
}

# Route Table Association
resource "aws_route_table_association" "mypublic_rta" {
    subnet_id = aws_subnet.mypublic_subnet.id
    route_table_id = aws_route_table.mypublic_rt.id
}

resource "aws_route_table_association" "myprivate_rta" {
    subnet_id = aws_subnet.myprivate_subnet.id
    route_table_id = aws_route_table.myprivate_rt.id
}
# Security Group Creation
resource "aws_security_group" "my_sg" {
    name = "Terraform-SG"
    description = "Security Group for Terraform EC2 Instance"
    vpc_id = aws_vpc.myvpc.id

     tags = {
        Name = "Terraform-SG"
  }
  
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }


  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
}

}
# Key Pair Creation
resource "aws_key_pair" "my_key" {
    key_name = "Terra-Key"
    public_key = file("C:\\Users\\SejalPawar\\Desktop\\git-projects\\terra-key.pub")
}

# EC2 Instance Creation
resource "aws_instance" "mypublic_ec2" {
    ami = "ami-06e3c045d79fd65d9"
    instance_type = "t3.micro"
    key_name = aws_key_pair.my_key.key_name
    vpc_security_group_ids = [aws_security_group.my_sg.id]
    subnet_id = aws_subnet.mypublic_subnet.id
    associate_public_ip_address = true

     tags = {
        Name = "Terraform-Public-Server"
  }

  root_block_device {
    volume_size = 10
    volume_type = "gp3"
  }
}

resource "aws_instance" "myprivate_ec2" {
    ami = "ami-06e3c045d79fd65d9"
    instance_type = "t3.micro"
    key_name = aws_key_pair.my_key.key_name
    vpc_security_group_ids = [aws_security_group.my_sg.id]
    subnet_id = aws_subnet.myprivate_subnet.id
    associate_public_ip_address = false

     tags = {
        Name = "Terraform-Private-Server"
  } 

    root_block_device {
        volume_size = 12
        volume_type = "gp3"
    }
  
}