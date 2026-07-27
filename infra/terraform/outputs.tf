output "vpc_id" {
  value = module.vpc.vpc_id
}

output "eks_cluster_endpoint" {
  value     = module.cluster.eks_cluster_endpoint
  sensitive = true
}
