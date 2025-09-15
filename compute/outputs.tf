output "cluster_name" {
  value = module.eks_cluster.cluster_id
}

output "cluster_endpoint" {
  value = module.eks_cluster.cluster_endpoint
}

output "node_group_name" {
  value = keys(module.eks_cluster.node_groups)[0]
}

output "node_instance_role" {
  value = module.eks_cluster.node_groups[keys(module.eks_cluster.node_groups)[0]].iam_role_name
}
