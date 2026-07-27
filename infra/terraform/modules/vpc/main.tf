resource "aws_vpc" "main" {
  cidr_block           = "10.20.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "lp-${var.environment_id}-vpc"
    EnvironmentId  = var.environment_id
    Owner          = var.owner
    CreatedBy      = var.created_by
    TTL_Expiration = var.ttl_expiration
  }
}

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.20.1.0/24"
  availability_zone       = "${var.region}a"
  map_public_ip_on_launch = true

  tags = {
    Name = "lp-${var.environment_id}-public"
    EnvironmentId  = var.environment_id
    Owner          = var.owner
    CreatedBy      = var.created_by
    TTL_Expiration = var.ttl_expiration
  }
}

resource "aws_subnet" "private" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.20.2.0/24"
  availability_zone = "${var.region}a"

  tags = {
    Name = "lp-${var.environment_id}-private"
    EnvironmentId  = var.environment_id
    Owner          = var.owner
    CreatedBy      = var.created_by
    TTL_Expiration = var.ttl_expiration
  }
}
