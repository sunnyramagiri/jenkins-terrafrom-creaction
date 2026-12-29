resource "aws_instance" "test_ins" {
  ami           = var.ami_id
  instance_type = var.instance_type
  count         = var.instance_count

  tags = {
    Name = "${var.instance_name}-${count.index + 1}"
  }
}

data "aws_ebs_volumes" "ec2_volumes" {
  for_each = {
    for idx, instance in aws_instance.test_ins :
    idx => instance.id
  }

  filter {
    name   = "attachment.instance-id"
    values = [each.value]
  }
}