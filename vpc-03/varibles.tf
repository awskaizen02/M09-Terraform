# String variable
variable "project_name" {
  type    = string
  default = "file"
}

# Boolean variable
variable "enable_public_ip" {
  type    = bool
  default = true
}

# Number variable
variable "instance_count" {
  type    = number
  default = 2
}

# Any variable
variable "default_value" {
  type    = any
  default = "my-default"
}

# List variable
variable "azs" {
  type    = list(string)
  default = ["ap-south-1a", "ap-south-1b"]
}

# Set variable
variable "tags_set" {
  type    = set(string)
  default = ["dev", "lab", "training"]
}

# Map variable
variable "subnet_cidrs" {
  type = map(string)
  default = {
    SN-1  = "10.0.1.0/24"
    SN-2  = "10.0.2.0/24"
    SN-3 = "10.0.3.0/24"
    SN-4 = "10.0.4.0/24"
  }
}

# Object variable
variable "ec2_config" {
  type = object({
    ami           = string
    instance_type = string
  })
  default = {
    ami           = "ami-07a00cf47dbbc844c"
    instance_type = "t2.micro"
  }
}

# Tuple variable
variable "tuple_example" {
  type    = tuple([string, number, bool])
  default = ["tuple-value", 42, true]
}

