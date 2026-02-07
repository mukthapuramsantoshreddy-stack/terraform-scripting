variable "instance_type" {
    type = string
    description = "create of the ec2 instance_type"
    default = "t2.micro"
} 
variable "ec2_instance_ami" {
    type = string
    description = "linux_server_ami_id"
    default = "ami-00ca570c1b6d79f36"
}
variable "ec2_instance_key_pair"{
    type = string
    description = "create of ec2 instance key pair"
    default = "linuxserver2"
}
variable "security_name"{
    description = "name of the security name"
    type = string
    default = "my_security_name"
} 
variable "security-description" {
    description = "description of security groups"
    type = string
    default = "all of all traffics"
}
variable "vpc_id"{
    description = "vpc id where the security groups is created"
    type = string
}
variable "ingrsess_rules"{
    type = list(object({
      from_port = number
      to_port = number
      protocol = string
      cidr_block = list(string) 
    }))

    default = [
        {
            from_port = 22
            to_port =22
            protocol = "tcp"
            cidr_block = ["0.0.0.0/0"]
        }
    ]
}
variable "egress_rules"{
    type = list(object({
      from_port = number 
      to_port = number 
      protocol = string
      cidr_block = list(string) 

    }))
    default = [ {
      from_port = 0
      to_port = 0
      protocol = "-1"
      cidr_block = [ "0.0.0.0/0"]
    } ]
}    





  

  
