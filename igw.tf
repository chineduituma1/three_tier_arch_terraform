resource "aws_internet_gateway" "threetierigw" {
    vpc_id = aws_vpc.threetiervpc.id

    tags = {
        Name = var.igw_name
    }
  
}
