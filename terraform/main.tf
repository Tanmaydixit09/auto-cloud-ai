
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

# Read existing EC2 instance without modifying it
data "aws_instance" "auto_cloud_ai" {
  instance_id = "i-0c56dc938c77b0ac2"
}
# Read existing Security Group without modifying it
data "aws_security_group" "auto_cloud_ai_sg" {
  id = "sg-0282e6a6d8de7028b"
}

output "instance_id" {
  value = data.aws_instance.auto_cloud_ai.id
}

output "instance_state" {
  value = data.aws_instance.auto_cloud_ai.instance_state
}

output "public_ip" {
  value = data.aws_instance.auto_cloud_ai.public_ip
}

output "instance_type" {
  value = data.aws_instance.auto_cloud_ai.instance_type
}

output "security_group_name" {
  value = data.aws_security_group.auto_cloud_ai_sg.name
}
