resource "aws_launch_template" "launch_template" {
  name                = "launch_template"
  image_id           = data.aws_ssm_parameter.instance_ami.value
  instance_type      = var.instance_type
  key_name  = var.key_pair

  tags = {
    Name = "Launch Template"
  }  
}