output "eks_cluster_endpoint" {
  value     = aws_eks_cluster.main.endpoint
  sensitive = true
}

output "eks_cluster_name" {
  value = aws_eks_cluster.main.name
}
