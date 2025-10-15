resource "aws_subnet" "pub_subnet1"{
    vpc_id = aws_vpc.threetiervpc.id
    cidr_block = var.public_subnets[0]
    availability_zone = var.availability_zones[0]
    map_public_ip_on_launch = true

    tags = {
        Name =var.public_subnets_name[0]
    }
}

resource "aws_subnet" "pub_subnet2"{
    vpc_id = aws_vpc.threetiervpc.id
    cidr_block = var.public_subnets[1]
    availability_zone = var.availability_zones[1]
    map_public_ip_on_launch = true

    tags = {
        Name =var.public_subnets_name[1]
    }
}

resource "aws_subnet" "priv_subnet1"{
    vpc_id = aws_vpc.threetiervpc.id
    cidr_block = var.private_subnets[0]
    availability_zone = var.availability_zones[0]

    tags = {
        Name =var.private_subnets_name[0]
    }
}

resource "aws_subnet" "priv_subnet2"{
    vpc_id = aws_vpc.threetiervpc.id
    cidr_block = var.private_subnets[1]
    availability_zone = var.availability_zones[1]

    tags = {
        Name =var.private_subnets_name[1]
    }
}