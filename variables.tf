variable "instance_type" {
  description = "EC2 instance type"
  default     = "t3.micro"
}

variable "ami_id" {
  description = "Amazon Linux 2023 AMI"
  default     = "ami-00ca32bbc84273381" # based on your region
}

variable "key_name" {
  description = "Name of the existing AWS key pair"
  type        = string
  default     = "terraform-key"
}
