output "vpc_id" {
  value = module.vpc.vpc_id
}

output "subnet_id" {
  value = module.vpc.subnet_id
}

output "gke_cluster_endpoint" {
  value     = module.cluster.gke_cluster_endpoint
  sensitive = true
}
