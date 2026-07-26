variable "vpc_id" {
  description = "The ID of the VPC where the subnets will be created."
  type        = string
}

variable "public_subnet" {
  description = "A list of public subnet CIDR blocks."
  type        = list(string)
}

variable "alb_sg" {
  description = "The security group ID for the ALB."
  type        = string
}

variable "target_instance" {
  description = "The ID of the target instance to be registered with the ALB."
  type        = string
}
