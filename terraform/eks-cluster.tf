module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "20.8.4"

  cluster_name    = "myapp-eks-cluster"
  cluster_version = "1.28"
  subnet_ids      = module.myapp-vpc.private_subnets
  vpc_id          = module.myapp-vpc.vpc_id

  cluster_endpoint_public_access = true
  authentication_mode            = "API" # 👈 Add this line

  eks_managed_node_groups = {
    default = {
      desired_size   = 2
      max_size       = 3
      min_size       = 1
      instance_types = ["t3.medium"]
      capacity_type  = "ON_DEMAND"
    }
  }

  access_entries = {
    admin = {
      principal_arn = "arn:aws:iam::061430552953:user/umarfarooq.vu3@gmail.com"
      permissions = {
        type = "ADMIN"
      }
    }
  }

  tags = {
    Environment = "dev"
    Terraform   = "true"
  }
}
