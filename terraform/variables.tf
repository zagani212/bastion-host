variable "ami" {
  type        = string
  description = "AMI"
}

variable "instance_type" {
  type        = string
  description = "Instance type"
}

variable "public_subnet_cidr_block" {
  description = "Public subnet cidr block"
}

variable "private_subnet_cidr_block" {
  description = "Public subnet cidr block"
}