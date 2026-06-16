#name
#ami
#region
#key_pair
#security_group || VPc
#volumes

#keypair creation

resource "aws_key_pair" "mykey" {
  key_name   = "ec2-key"
  public_key = file("terra-key.pub")
}

#vpc creation

resource "aws_default_vpc" "default" {
  
}

#security group creation

resource "aws_security_group" "mysec" {
  name        = "my-sec-grp"
  description = "Allow SSH and HTTP traffic anything"
  vpc_id     = aws_default_vpc.default.id  #interpolation to get vpc id
  
  tags = {
    Name = "my-sec-grp"
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow SSH from anywhere"
    }   
    ingress { 
    from_port   = 80
    to_port     = 80        
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow HTTP from anywhere"
    }
    
    egress {
    from_port   = 0     
    to_port     = 0
    protocol    = "-1"  
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow all outbound traffic"
    }
}


resource "aws_instance" "myec2" {
  ami           = var.amiid
  instance_type = each.value
  key_name      = aws_key_pair.mykey.key_name
  security_groups = [aws_security_group.mysec.name]
  user_data     = file("nginx.sh")
  
  for_each = tomap({
    myyy = "t3.micro",
    mineeee = "t3.small"
})

 

  tags = {
    Name = each.key
  }

  root_block_device {
    volume_size = var.env == "dev" ? 10 : var.default_root_storage
    volume_type = "gp3"
  }
}