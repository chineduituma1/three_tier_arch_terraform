resource "aws_route_table" "publicroutetable" {
    vpc_id = aws_vpc.threetiervpc.id

    route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.threetierigw.id
  }

    route {
    ipv6_cidr_block = "::/0"
    gateway_id = aws_internet_gateway.threetierigw.id
  }

    tags = {
        Name = var.public_rt_name
    }
}

resource "aws_route_table_association" "public_association1" {
    subnet_id = aws_subnet.pub_subnet1.id
    route_table_id = aws_route_table.publicroutetable.id
}

resource "aws_route_table_association" "public_association2" {
    subnet_id = aws_subnet.pub_subnet2.id
    route_table_id = aws_route_table.publicroutetable.id
}

resource "aws_route_table" "privateroutetable" {
    vpc_id = aws_vpc.threetiervpc.id

    tags = {
        Name = var.private_rt_name
    }
}

resource "aws_route_table_association" "private_association1" {
    subnet_id = aws_subnet.priv_subnet1.id
    route_table_id = aws_route_table.publicroutetable.id
}

resource "aws_route_table_association" "private_association2" {
    subnet_id = aws_subnet.priv_subnet2.id
    route_table_id = aws_route_table.publicroutetable.id
}

resource "aws_eip" "nat_eip" {
    domain = "vpc"
}

resource "aws_nat_gateway" "nat" {
    allocation_id = aws_eip.nat_eip.id
    subnet_id = aws_subnet.pub_subnet1.id

    tags = {
        Name = "NAT Gateway"
    }

    depends_on = [ aws_internet_gateway.threetierigw ]
}