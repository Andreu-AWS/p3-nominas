resource "aws_security_group" "p3-alb-sg" {
  name        = "p3-alb-sg"
  description = "Grupo de seguridad de ALB"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "p3-alb-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "p3-alb-sg" {
  security_group_id = aws_security_group.p3-alb-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}


resource "aws_vpc_security_group_egress_rule" "alb-to-ec2" {
  security_group_id            = aws_security_group.p3-alb-sg.id
  referenced_security_group_id = aws_security_group.p3-ec2-sg.id
  ip_protocol                  = "tcp"
  from_port                    = 8000
  to_port                      = 8000
}

resource "aws_security_group" "p3-ec2-sg" {
  name        = "p3-ec2-sg"
  description = "Grupo de seguridad de instancia EC2"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "p3-ec2-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "p3-ec2-sg" {
  security_group_id            = aws_security_group.p3-ec2-sg.id
  referenced_security_group_id = aws_security_group.p3-alb-sg.id
  from_port                    = 8000
  ip_protocol                  = "tcp"
  to_port                      = 8000
}


resource "aws_vpc_security_group_egress_rule" "ec2_to_rds" {
  security_group_id            = aws_security_group.p3-ec2-sg.id
  referenced_security_group_id = aws_security_group.p3-rds-sg.id
  ip_protocol                  = "tcp"
  from_port                    = 3306
  to_port                      = 3306

}
resource "aws_vpc_security_group_egress_rule" "ec2_to_internet" {
  security_group_id = aws_security_group.p3-ec2-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "tcp"
  from_port         = 443
  to_port           = 443
}


resource "aws_security_group" "p3-rds-sg" {
  name        = "p3-rds-sg"
  description = "Grupo de seguridad de RDS"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "p3-rds-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "p3-rds-sg" {
  security_group_id            = aws_security_group.p3-rds-sg.id
  referenced_security_group_id = aws_security_group.p3-ec2-sg.id
  from_port                    = 3306
  ip_protocol                  = "tcp"
  to_port                      = 3306
}

