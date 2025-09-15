module "eks_cluster" {
  source  = "terraform-aws-modules/eks/aws"
  version = "21.2.0"

  cluster_name           = var.cluster_name
  cluster_version        = var.k8s_version
  cluster_role_arn       = var.cluster_role_arn
  subnet_ids             = var.subnet_ids
  endpoint_private_access = var.endpoint_private_access
  endpoint_public_access  = var.endpoint_public_access
  tags                   = var.tags

  node_groups = {
    main_nodes = {
      name            = var.node_group_name
      node_role_arn   = var.node_role_arn
      desired_capacity = var.desired_capacity
      min_size        = var.min_size
      max_size        = var.max_size
      instance_types  = var.instance_types
      disk_size       = var.node_disk_size
      ami_type        = var.ami_type
      tags            = var.node_tags
    }
  }
}
