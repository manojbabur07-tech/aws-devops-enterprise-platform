variable "project_name" {
  type        = string
  description = "Prefix used for naming and tagging VPC resources"
}

variable "aws_region" {
  type    = string
  default = "ap-south-1"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "azs" {
  type    = list(string)
  default = ["ap-south-1a", "ap-south-1b"]
}

variable "public_subnet_cidrs" {
  type    = list(string)
  default = ["10.0.0.0/20", "10.0.16.0/20"]
}

variable "private_subnet_cidrs" {
  type    = list(string)
  default = ["10.0.128.0/20", "10.0.144.0/20"]
}

variable "db_subnet_cidrs" {
  type    = list(string)
  default = ["10.0.200.0/24", "10.0.201.0/24"]
}

variable "enable_nat_gateway" {
  type        = bool
  default     = false
  description = "Toggle single NAT Gateway (false for $0 lab, true for private prod nodes)"
}
