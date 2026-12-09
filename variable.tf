variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "cluster_name" {
  type    = string
  default = "dev-eks"
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "Private subnet IDs for the EKS cluster and managed node group."

  default = [
    "subnet-02b2facb986b86601",
    "subnet-004e12cfcbc98b621",
    "subnet-0e9272cbed90dc89c",
  ]
}

