resource "aws_lb" "alb" {

  name = "application-alb"

  internal = false

  load_balancer_type = "application"

  security_groups = [
    var.alb_sg
  ]

  subnets = var.public_subnets
}

resource "aws_lb_target_group" "tg" {

  name = "web-tg"

  port = 80

  protocol = "HTTP"

  vpc_id = var.vpc_id
}

resource "aws_lb_target_group_attachment" "ec2" {

  target_group_arn = aws_lb_target_group.tg.arn

  target_id = var.target_instance

  port = 80
}

resource "aws_lb_listener" "http" {

  load_balancer_arn = aws_lb.alb.arn

  port = 80

  protocol = "HTTP"

  default_action {

    type = "forward"

    target_group_arn = aws_lb_target_group.tg.arn
  }
}