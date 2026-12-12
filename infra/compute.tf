resource "aws_iam_role" "p3_ec2_ssm_role" {
  name = "p3-ec2-ssm-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      },
    ]
  })

  tags = {
    Name = "p3-ec2-ssm-role"
  }
}
resource "aws_iam_role_policy_attachment" "p3_ec2_ssm_role_attach" {
  role       = aws_iam_role.p3_ec2_ssm_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}
resource "aws_iam_instance_profile" "p3_ssm_instance_profile" {
  name = "p3-ssm-instance-profile"
  role = aws_iam_role.p3_ec2_ssm_role.name
}

data "aws_ami" "al2023_arm" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-arm64"]
  }


  filter {
    name   = "architecture"
    values = ["arm64"]
  }
}
resource "aws_instance" "backend" {
  ami                    = data.aws_ami.al2023_arm.id
  instance_type          = "t4g.micro"
  subnet_id              = aws_subnet.privada-A.id
  vpc_security_group_ids = [aws_security_group.p3-ec2-sg.id]
  iam_instance_profile   = aws_iam_instance_profile.p3_ssm_instance_profile.name
  user_data              = file("${path.module}/../scripts/hardening.sh")

  metadata_options {
    http_tokens = "required"
  }

  root_block_device {
    encrypted = true
  }

  tags = {
    Name = "p3-backend"
  }
}