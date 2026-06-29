
variable "ami_id" {
    type   = string
    default = "ami-0220d79f3f480ecf5"
    description = "RHEL DevOps image"

    }

variable "project" {
    type = string
    default = "roboshop"
}

variable "environment" {
    type = string
    default = "dev"
}

variable "component" {
    type = string
    default = "testing"

}

variable "instance_type" {
    default = "t3.micro"
    type = string
    
    validation {
        condition     = contains(["t3.micro", "t3.small", "t3.medium"], var.instance_type)
        error_message = "Instance type should be either t3.micro or t3.small"
    }
}

variable "sg_ids" {
    type = list
    default = ["sg-0c7360b7626248de7"]
}

# Optional
variable "ec2_tags" {
    default = {
        Purpose = "module-demo"
    }
    type = map
}