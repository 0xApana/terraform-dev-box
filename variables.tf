variable "aws_region" {
  description = "AWS region to deploy in"
  type        = string
  default     = "us-east-2"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

# variable "ami_id" {
#   description = "Ubuntu 22.04 AMI ID for your region"
#   type        = string
#   # find the right one for your region: https://cloud-images.ubuntu.com/locator/ec2/
# }