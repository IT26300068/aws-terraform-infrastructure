variable "aws_region" {
  type    = string
  default = "ap-south-1"
}

variable "aws_instance" {
  type    = string
  default = "t3.micro"
}

variable "bucket_list" {
  type = string
}
variable "allowed_cidr" {
  type = string
}