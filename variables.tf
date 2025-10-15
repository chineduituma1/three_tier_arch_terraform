variable "region" {
    default = "eu-west-1"
    type = string
}

variable "key_pair" {
    default = "cba2_keypair"
    type = string
}

variable "availability_zones" {
    default = ["eu-west-1a","eu-west-1b"]
    type = list
}

variable "vpc_name" {
    default = "3tier_vpc"
    type =string
}

variable "public_subnets_name"{
    default = ["Public subnet 1","Public Subnet 2"]
    type = list
}

variable "private_subnets_name"{
    default = ["Private subnet 1","Private Subnet 2"]
    type = list
}

variable "vpc_cidr" {
    default ="10.0.0.0/16"
    type = string
}

variable "public_subnets" {
    default = ["10.0.1.0/24","10.0.2.0/24"]
    type = list
}

variable "private_subnets" {
    default = ["10.0.3.0/24","10.0.4.0/24"]
    type = list
}

variable "igw_name" {
    default = "Internet Gateway"
    type = string
}

variable "public_rt_name" {
    default = "Public Route Table"
    type = string
}

variable "private_rt_name" {
    default = "Private Route Table"
    type = string
}

variable "internetlb_name" {
    default = "Internet LB"
    type = string
}

variable "internallb_name" {
    default = "Internal LB"
    type = string
}

variable "db_username" {
  default     = "mydatabase"
  type = string
}

variable "db_password" {
  default     = "mydatabasepassword$"
  type = string
}

variable "db_name" {
  default     = "mydatabasename"
  type = string
}

variable "instance_type" {
  default     = "t2.micro"
  type = string
}