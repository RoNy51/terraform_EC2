variable "aws_instance_type" {
  default = "t3.micro"
  type    = string
}

variable "amiid" {
  default = "ami-06468be052a4195a6"
  type    = string
}

variable "default_root_storage" {
  default = 8
  type    = number
}

variable "env"{
    default = "prd"
    type    = string
}