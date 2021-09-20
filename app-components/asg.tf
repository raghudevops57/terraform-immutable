resource "aws_autoscaling_group" "asg" {
  name                              = "${var.COMPONENT}-${var.ENV}"
  desired_capacity                  = var.CAPACITY
  max_size                          = var.CAP_MAX
  min_size                          = var.CAP_MIN
  vpc_zone_identifier               = data.terraform_remote_state.vpc.outputs.PRIVATE_SUBNETS
  launch_template {
    id                              = aws_launch_template.ltemplate.id
    version                         = "$Latest"
  }
  target_group_arns                 = [aws_lb_target_group.target-group.arn]
}

