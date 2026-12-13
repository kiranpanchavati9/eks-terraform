terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
    null = {
      source  = "hashicorp/null"
      version = "3.3.2"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

resource "aws_eks_cluster" "this" {
  name     = var.cluster_name
  role_arn = aws_iam_role.eks_cluster.arn

  access_config {
    authentication_mode                         = "API"
    bootstrap_cluster_creator_admin_permissions = true
  }

  vpc_config {
    subnet_ids              = var.private_subnet_ids
    endpoint_private_access = true
    endpoint_public_access  = false
  }

  depends_on = [aws_iam_role_policy_attachment.eks_cluster]
}


resource "aws_vpc_security_group_ingress_rule" "eks_api_from_ec2" {
  ip_protocol       = "tcp"
  from_port = 443
  to_port = 443
  security_group_id = aws_eks_cluster.this.vpc_config[0].cluster_security_group_id
  description = "Allow kubectl from the EC2 admin host"
  referenced_security_group_id = "sg-02d2ebc3b9af4f158"
}


resource "aws_eks_node_group" "workers" {
  cluster_name    = aws_eks_cluster.this.name
  node_group_name = "workers"
  node_role_arn   = aws_iam_role.eks_workers.arn
  subnet_ids      = var.private_subnet_ids
  instance_types  = ["t3.large"]
  ami_type        = "AL2023_x86_64_STANDARD"

  scaling_config {
    min_size     = 1
    max_size     = 10
    desired_size = 1
  }

  lifecycle {
    ignore_changes = [scaling_config[0].desired_size]
  }

  depends_on = [aws_iam_role_policy_attachment.eks_workers]
}

resource "null_resource" "kubeconfig" {
  triggers = {
    cluster = timestamp()
  }

  provisioner "local-exec" {
    interpreter = ["/bin/bash", "-c"]
    command     = <<-EOT
      cd /tmp

      # AWS CLI
      curl -sSL https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip -o awscliv2.zip
      yum install -y unzip
      unzip -oq awscliv2.zip
      ./aws/install --update
      ln -sf /usr/local/aws-cli/v2/current/bin/aws /usr/bin/aws

      # kubectl
      curl -sSLO https://dl.k8s.io/release/$(curl -sL https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl
      install -m 0755 kubectl /usr/bin/kubectl

      # kubeconfig
      aws eks update-kubeconfig --name ${aws_eks_cluster.this.name} --region us-east-1

      aws --version
      kubectl version --client
      kubectl get nodes
    EOT
  }

  depends_on = [aws_eks_node_group.workers]
}


