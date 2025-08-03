provider "aws" {
  region = "us-east-1"
}

provider "kubernetes" {
  config_path = "~/.kube/config"
  config_context = "arn:aws:eks:us-east-1:061430552953:cluster/myapp-eks-cluster"
}
