resource "aws_instance" "test_ins11" {
  ami           = var.ami_id
  instance_type = var.instance_type
  count         = var.instance_count

  tags = {
    Name = "${var.instance_name}-${count.index + 1}"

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