variable "aws_region" { default = "eu-north-1b" }
variable "vpc_cidr"   { default = "10.0.0.0/16" }
variable "public_subnets" { type = list(string) default = ["10.0.1.0/24","10.0.2.0/24"] }
variable "private_subnets" { type = list(string) default = ["10.0.11.0/24","10.0.12.0/24"] }
variable "app_image_uri" { description = "ECR image URI for the Node app" }
variable "mongo_connection_string" { description = "MongoDB connection string (in secrets manager or var)" }
