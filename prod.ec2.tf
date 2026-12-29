
resource "aws_security_group" "ec2_sg" {
  name        = "terraform-ec2-sg"
  description = "Allow SSH access to EC2"

  ingress {
    description = "SSH access from my IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["15.252.122.104/32"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "terraform-ec2-sg"
  }
}

resource "aws_instance" "test_ins11" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  count                  = var.instance_count
  key_name               = "test-key"
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  tags = {
    Name = "${var.instance_name}-${count.index + 1}"
  }

  lifecycle {
    prevent_destroy = false
  }
}




data "aws_ebs_volumes" "ec2_volumes" {
  for_each = {
    for idx, instance in aws_instance.test_ins11 :
    idx => instance.id
  }

  filter {
    name   = "attachment.instance-id"
    values = [each.value]
  }
}