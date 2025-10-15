resource "aws_autoscaling_group" "autoscaling" {
  desired_capacity          = 2
  max_size                  = 3
  min_size                  = 1
  launch_template {
    id      = aws_launch_template.launch_template.id
    version = "$Latest"
  }
  vpc_zone_identifier       = [aws_subnet.pub_subnet1.id,aws_subnet.pub_subnet2.id]
}