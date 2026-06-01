resource "aws_launch_template" "django" {

  name_prefix = "django-template"

  image_id = data.aws_ami.amazon_linux.id

  instance_type = "t2.micro"

  vpc_security_group_ids = [
    aws_security_group.ec2.id
  ]

  user_data = base64encode(
    file("${path.module}/userdata.sh")
  )

  tags = {
    Name = "django-template"
  }

  metadata_options {
    http_tokens = "required"
  }

  monitoring {
    enabled = true
  }

}