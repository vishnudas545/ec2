variable "project_name" {
  type        = string
  description = "name of the project"
  default     = "Swiggy"
}

variable "project_env" {
  type        = string
  description = "project environment"
  default     = "Production"
}

variable "project_owner" {
  type        = string
  description = "project owner"
  default     = "SUIIII"
}

variable "region" {
  type        = string
  description = "my_region"
  default     = "ap-south-1"
}


variable "VPC_CIDR_Block" {
  type        = string
  description = "VPC network address"
  default     = "172.16.0.0/16"
}

variable "instance_type" {
  type        = string
  description = "instance_type"
  default     = "t2.micro"
}

variable "ami_id" {
  type        = string
  description = "ami"
  default     = "ami-02e94b011299ef128"
}


variable "domain" {
  type        = string
  description = "name"
  default     = "vishnuwedspreksha.art"
}

variable "hostname" {
  type        = string
  description = "name"
  default     = "alwayslove"
}

variable "b_hostname" {
  type        = string
  description = "name"
  default     = "love"
}

