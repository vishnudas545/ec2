resource "aws_key_pair" "myproject" {
  key_name   = "${var.project_name}-${var.project_env}"
  public_key = file("mykey.pub")
  tags = {
    Name = "${var.project_name}-${var.project_env}"
  }
}

resource "aws_security_group" "ec2_sg" {
  name        = "${var.project_name}-${var.project_env}-sg"
  description = "${var.project_name} ${var.project_env} environment"

  # Ingress rules
  ingress {
    description = "Allow SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow HTTPS"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }


  tags = {
    Name        = "${var.project_name}-${var.project_env}-sg"
    Project     = var.project_name
    Environment = var.project_env
    Owner       = var.project_owner
  }
}

# 🔹 EC2 Instance
resource "aws_instance" "my_ec2" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  user_data              = "file(userdata.sh)"
  key_name               = aws_key_pair.myproject.id
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  tags = {
    Name        = "${var.project_name}-${var.project_env}-ec2"
    Project     = var.project_name
    Environment = var.project_env
    Owner       = var.project_owner
  }
}

resource "aws_route53_record" "frontend" {
  zone_id = data.aws_route53_zone.selected.zone_id
  name    = "${var.hostname}.${var.domain}"
  type    = "A"
  ttl     = "300"
  records = [aws_instance.my_ec2.public_ip]
}

resource "aws_route53_record" "backend" {
  zone_id = data.aws_route53_zone.selected.zone_id
  name    = "${var.b_hostname}.${var.domain}"
  type    = "A"
  ttl     = "300"
  records = [aws_instance.my_ec2.public_ip]
}
