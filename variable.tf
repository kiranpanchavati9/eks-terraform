variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "cluster_name" {
  type    = string
  default = "dev-eks"
}

variable "private_subnet_ids" {
  description = "Private subnet IDs"
  type        = list(string)
  default = [
    "subnet-0e9272cbed90dc89c",
    "subnet-05ff6038d2dcf648e"
  ]
}

variable "env" {
  type        = string
  description = "Deployment environment"
  default     = "dev"
}