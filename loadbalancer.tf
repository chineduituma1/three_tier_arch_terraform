resource "aws_lb" "internetlb" {
    name = "lb-internet"
    internal = false
    load_balancer_type = "application"
    subnets = [aws_subnet.pub_subnet1.id,aws_subnet.pub_subnet2.id]

    tags ={
        Name = var.internetlb_name
    }


}

resource "aws_lb" "internallb" {
    name = "lb-internal"
    internal = true
    load_balancer_type = "application"
    subnets = [aws_subnet.priv_subnet1.id,aws_subnet.priv_subnet2.id]

    tags ={
        Name = var.internallb_name
    }
}