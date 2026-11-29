resource "aws_lb" "alb" {
  name               = "migration-alb"
  internal           = false
  load_balancer_type = "application"

  security_groups = [aws_security_group.alb.id]

  subnets = [
    aws_subnet.public_a.id,
    aws_subnet.public_b.id,
  ]

  enable_deletion_protection = false

  tags = {
    Name = "migration-alb"
  }
}

resource "aws_lb_target_group" "app_tg" {
  name        = "migration-app-tg"
  port        = 80
  protocol    = "HTTP"
  target_type = "instance"
  vpc_id      = aws_vpc.migration.id

  health_check {
    path                = "/"
    protocol            = "HTTP"
    matcher             = "200"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }

  tags = {
    Name = "migration-app-tg"
  }
}

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.app_tg.arn
  }
}

################################################
# Linux Migration Server Target Group Attachment
#################################################

resource "aws_lb_target_group_attachment" "migration_server" {
  count            = length(aws_instance.migration_server)
  target_group_arn = aws_lb_target_group.app_tg.arn
  target_id        = aws_instance.migration_server[count.index].id
  port             = 80
}