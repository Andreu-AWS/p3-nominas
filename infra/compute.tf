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