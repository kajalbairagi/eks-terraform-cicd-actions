resource "aws_subnet" "public" {

  count = 2

  vpc_id = aws_vpc.main.id

  cidr_block = element(
    ["10.0.1.0/24", "10.0.2.0/24"],
    count.index
  )

  availability_zone = data.aws_availability_zones.available.names[count.index]

  map_public_ip_on_launch = true

  tags = {
    Name = "${var.cluster_name}-public-${count.index + 1}"

    "kubernetes.io/role/elb" = "1"

    Project = "Pathnex-Training"
  }
}

resource "aws_subnet" "private" {

  count = 2

  vpc_id = aws_vpc.main.id

  cidr_block = element(
    ["10.0.11.0/24", "10.0.12.0/24"],
    count.index
  )

  availability_zone = data.aws_availability_zones.available.names[count.index]

  map_public_ip_on_launch = false

  tags = {
    Name = "${var.cluster_name}-private-${count.index + 1}"

    "kubernetes.io/role/internal-elb" = "1"

    Project = "Pathnex-Training"
  }
}