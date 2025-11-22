variable "env" {
    description = "This is our env for infra"
    type = string  
}

variable "bucket_name" {
    description = "This is env specific bucket name"
    type = string  
}

variable "instance_count" {
    description = "This is env specific instance count"
    type = number
}

variable "instance_type" {
    description = "This is env specific instance type"
    type = string  
}

variable "ec2_ami_id" {
    description = "This is instance ami id"
    type = string  
}

variable "hash_key" {
    description = "This is instance hash key"
    type = string  
}