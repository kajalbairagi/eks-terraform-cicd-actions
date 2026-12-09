# ---------------------------------------------------
# EKS Cluster Security Group
# ---------------------------------------------------

resource "aws_security_group" "eks_cluster" {

  name        = "${var.cluster_name}-cluster-sg"
  description = "Security group for EKS cluster"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "Allow HTTPS from VPC"
    protocol    = "tcp"
    from_port   = 443
    to_port     = 443
    cidr_blocks = [var.vpc_cidr]
  }

  egress {
    description = "Allow all outbound traffic"
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.cluster_name}-cluster-sg"
  }
}


# ---------------------------------------------------
# EKS Worker Node Security Group
# ---------------------------------------------------

resource "aws_security_group" "eks_nodes" {

  name        = "${var.cluster_name}-nodes-sg"
  description = "Security group for EKS worker nodes"
  vpc_id      = aws_vpc.main.id

  egress {
    description = "Allow outbound traffic"
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.cluster_name}-nodes-sg"
  }
}


# ---------------------------------------------------
# Node-to-Node Communication
# ---------------------------------------------------

resource "aws_vpc_security_group_ingress_rule" "nodes_self" {

  security_group_id = aws_security_group.eks_nodes.id

  referenced_security_group_id = aws_security_group.eks_nodes.id

  ip_protocol = "-1"

  description = "Allow worker nodes to communicate with each other"
}


# ---------------------------------------------------
# Cluster-to-Node Communication
# ---------------------------------------------------

resource "aws_vpc_security_group_ingress_rule" "cluster_to_nodes" {

  security_group_id = aws_security_group.eks_nodes.id

  referenced_security_group_id = aws_security_group.eks_cluster.id

  ip_protocol = "tcp"

  from_port = 1025
  to_port   = 65535

  description = "Allow EKS cluster to communicate with worker nodes"
}