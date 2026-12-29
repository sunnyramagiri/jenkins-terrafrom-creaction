resource "aws_instance" "test_ins" {
  count         = 2
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"

  tags = {
    Name = "my-test-int-${count.index + 1}"
  }

  lifecycle {
    prevent_destroy = true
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