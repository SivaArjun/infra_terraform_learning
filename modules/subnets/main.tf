resource "aws_subnet" "public" {
  count                   = length(var.public_subnet)
  vpc_id                  = var.vpc_id
  cidr_block              = var.public_subnet[count.index]
  availability_zone       = var.availability_zone[count.index]
  map_public_ip_on_launch = true

  tags = merge(
    var.tags,
    {
      Name = "${var.name_prefix}-public-subnet"
    }
  )
}

resource "aws_subnet" "private" {

  count = length(var.private_subnets)

  vpc_id = var.vpc_id

  cidr_block = var.private_subnets[count.index]

  availability_zone = var.availability_zones[count.index]

  tags = {
    Name = "private-${count.index}"
  }
}