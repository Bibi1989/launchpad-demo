resource "aws_iam_role" "eks_cluster" {
  name = "lp-${var.environment_id}-eks-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = {
        Service = "eks.amazonaws.com"
      }
    }]
  })

  tags = {
    EnvironmentId  = var.environment_id
    Owner          = var.owner
    CreatedBy      = var.created_by
    TTL_Expiration = var.ttl_expiration
  }
}

resource "aws_eks_cluster" "main" {
  name     = "lp-${var.environment_id}-eks"
  role_arn = aws_iam_role.eks_cluster.arn

  vpc_config {
    subnet_ids = var.subnet_ids
  }

  tags = {
    EnvironmentId  = var.environment_id
    Owner          = var.owner
    CreatedBy      = var.created_by
    TTL_Expiration = var.ttl_expiration
  }
}
