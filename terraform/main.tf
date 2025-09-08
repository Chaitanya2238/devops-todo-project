# Define the cloud provider we are using (AWS) and the region.
provider "aws" {
  region = "us-east-1"
}

# Define the EC2 instance (our virtual server).
resource "aws_instance" "todo_app_server" {
  # We'll use an Amazon Linux 2 AMI. This is a common and stable choice.
  ami           = "ami-00ca32bbc84273381" 
  
  # t2.micro is eligible for the AWS Free Tier.
  instance_type = "t2.micro"             

  # Attach the security group (firewall rules) we define below.
  vpc_security_group_ids = [aws_security_group.web_sg.id]

  # IMPORTANT: Replace this with the name of your own EC2 Key Pair.
  key_name               = "default-ec2" 

  tags = {
    Name = "ToDo-App-Server"
  }
}

# Define the security group (virtual firewall).
resource "aws_security_group" "web_sg" {
  name        = "todo-app-sg"
  description = "Allow required traffic for the ToDo App"

  # Ingress (inbound) rule for our application on port 5000.
  ingress {
    description = "Allow App traffic"
    from_port   = 5000
    to_port     = 5000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # Allows traffic from any IP address.
  }

  # Ingress (inbound) rule for SSH on port 22 so Ansible can connect.
  ingress {
    description = "Allow SSH traffic"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # WARNING: For a real project, restrict this to your IP.
  }

  # Egress (outbound) rule to allow the server to access the internet.
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Define an output variable to display the public IP after creation.
output "instance_public_ip" {
  value       = aws_instance.todo_app_server.public_ip
  description = "Public IP address of the EC2 instance."
}