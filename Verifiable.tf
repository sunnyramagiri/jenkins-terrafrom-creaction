variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "instance_name" {
  type    = string
  default = "my-test-int"
}

variable "ami_id" {
  type    = string
  default = "ami-0864a011ed449f3f0"
}

variable "instance_count" {
  type    = number
  default = 2
}

variable "security_group_rule" {
  type    = string
  default = "all_traffic"
}