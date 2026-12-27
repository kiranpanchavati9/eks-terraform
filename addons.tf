resource "aws_eks_addon" "pod-identity" {
  cluster_name = aws_eks_cluster.this.name
  addon_name   = "eks-pod-identity-agent"
}

resource "aws_eks_addon" "external-dns-identity" {
  depends_on = [aws_eks_addon.pod-identity]
  cluster_name = aws_eks_cluster.this.name
  addon_name   = "external-dns"
}

resource "aws_eks_pod_identity_association" "example" {
  cluster_name    = aws_eks_cluster.this.name
  namespace       = "default"
  service_account = "default"
  role_arn        = "arn:aws:iam::798701233543:role/dev-eks-pod-identity-role"
}

resource "aws_eks_pod_identity_association" "external-dns" {
  cluster_name    = aws_eks_cluster.this.name
  namespace       = "external-dns"
  service_account = "external-dns"
  role_arn        = aws_iam_role.external_dns.arn
}
