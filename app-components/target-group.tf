resource "aws_lb_target_group" "target-group" {
  name                    = "${var.COMPONENT}-${var.ENV}-tg"
  port                    = var.APP_PORT
  protocol                = "HTTP"
  vpc_id                  = data.terraform_remote_state.vpc.outputs.VPC_ID
  health_check            {
    enabled               = true
    path                  = "/health"
    healthy_threshold     = 2
    unhealthy_threshold   = 2
    timeout               = 2
    interval              = 5
  }
}

resource "aws_lb_listener_rule" "rule" {
  count                   = var.BACKEND ? 1 : 0
  listener_arn            = data.terraform_remote_state.alb.outputs.PRIVATE_LB_LISTENER_ARN
  priority                = var.LB_RULE_PRIORITY

  action {
    type                  = "forward"
    target_group_arn      = aws_lb_target_group.target-group.arn
  }

  condition {
    host_header {
      values              = ["${var.COMPONENT}-${var.ENV}.roboshop.internal"]
    }
  }
}

resource "aws_lb_listener" "frontend" {
  count                                 = var.BACKEND ? 0 : 1
  load_balancer_arn                     = data.terraform_remote_state.alb.outputs.PUBLIC_LB_ARN
  port                                  = "80"
  protocol                              = "HTTP"

  default_action {
    type                                = "forward"
    target_group_arn                    = aws_lb_target_group.target-group.arn
  }
}
