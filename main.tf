# define the provider
provider "aws" {
    region = "us-west-2"
    access_key = "my-access-key" # replace with your access key
    secret_key = "my-secret-key" # replace with your secret key
}

# define the web server instance
resource "aws_instance" "web_server" {
    ami           = "ami-0c55b159cbfafe1f0" # Amazon Linux 2 AMI
    instance_type = "t2.micro"

    tags = {
        Name = "Web Server"
        Environment = "Production"
    }
}

# define elastic IP
resource "aws_eip" "web_eip" {
    instance = aws_instance.web_server.id
    domain   = "vpc"
}

# define the security group
resource "aws_security_group" "web_sg" {
    name        = "web_sg"
    description = "Allow HTTP and SSH traffic"
    vpc_id      = "my-vpc-id" # replace with your VPC ID
    ingress {
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
}

