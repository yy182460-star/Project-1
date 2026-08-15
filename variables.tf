variable "region" {
    description = "The AWS region to deploy resources in"
    type        = string
    default     = "ap-south-1"
}

variable "ami" {
    description = "The AMI ID to use for the EC2 instance"
    type        = string
    default     = "ami-01a00762f46d584a1" // Example AMI ID, replace with a valid one
}

variable "instance_type" {
    description = "The type of instance to use"
    type        = string
    default     = "t3.micro"
}
