variable "cluster_name" {}
variable "cluster_role_arn" {}
variable "k8s_version" {}
variable "subnet_ids" {
  type = list(string)
}
variable "endpoint_private_access" {
  type = bool
}
variable "endpoint_public_access" {
  type = bool
}
variable "tags" {
  type = map(string)
}

variable "node_group_name" {}
variable "node_role_arn" {}
variable "desired_capacity" {
  type = number
}
variable "min_size" {
  type = number
}
variable "max_size" {
  type = number
}
variable "instance_types" {
  type = list(string)
}
variable "node_disk_size" {
  type = number
}
variable "ami_type" {}
variable "node_tags" {
  type = map(string)
}
