resource "aws_lb" "django" {

  name = "django-alb"

  internal = false

  load_balancer_type = "application"

  security_groups = [
    aws_security_group.alb.id
  ]

  subnets = [
    aws_subnet.public_a.id,
    aws_subnet.public_b.id
  ]

  tags = {
    Name = "django-alb"
  }
}

resource "aws_lb_target_group" "django" {

  name     = "django-target-group"

  port     = 8000

  protocol = "HTTP"

  vpc_id   = aws_vpc.main.id

  health_check {

    enabled  = true

    path     = "/health/"

    protocol = "HTTP"

    matcher  = "200"
  }
}

resource "aws_lb_listener" "http" {

  load_balancer_arn = aws_lb.django.arn

  port = 80

  protocol = "HTTP"

  default_action {

    type = "forward"

    target_group_arn = aws_lb_target_group.django.arn
  }
}