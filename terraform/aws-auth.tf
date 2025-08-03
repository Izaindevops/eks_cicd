resource "kubernetes_config_map" "aws_auth" {
  depends_on = [module.eks]

  metadata {
    name      = "aws-auth"
    namespace = "kube-system"
  }

  data = {
    mapUsers = yamlencode([
      {
        userarn  = "arn:aws:iam::061430552953:user/umarfarooq.vu3@gmail.com"
        username = "umarfarooq"
        groups   = ["system:masters"]
      }
    ])
  }
}
