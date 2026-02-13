module "eks" {

  compute_config = {
    enabled = false
  }

  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

  name               = local.name
  kubernetes_version = "1.33"

  endpoint_public_access = true

  vpc_id = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets
  control_plane_subnet_ids = module.vpc.intra_subnets

  # NODE GROUPS
  eks_managed_node_groups = {
    eks_cluster_ng = {
      name = "${local.name}-ng"

      instance_types = ["t3.micro"]
      min_size     = 2
      max_size     = 3
      desired_size = 2

      capacity_type = "SPOT"
    }
  }

  addons = {
    vpc-cni = {
      most_recent = true
    }
    kube-proxy = {
      most-recent = true
    }
    coredns = {
      most-recent = true
    }
  }

  tags = {
    Environment = local.env
    Terraform = "true"
  }
}