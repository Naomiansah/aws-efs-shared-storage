# Security group for EC2 instances
resource "aws_security_group" "ec2_sg" {
  name        = "efs-demo-ec2-sg"
  description = "Allow SSH access to EC2 instances"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "Allow SSH from anywhere for demo only"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "efs-demo-ec2-sg"
  }
}

# Security group for EFS
resource "aws_security_group" "efs_sg" {
  name        = "efs-demo-efs-sg"
  description = "Allow NFS traffic from EC2 instances"
  vpc_id      = aws_vpc.main.id

  ingress {
    description     = "Allow NFS from EC2 security group"
    from_port       = 2049
    to_port         = 2049
    protocol        = "tcp"
    security_groups = [aws_security_group.ec2_sg.id]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "efs-demo-efs-sg"
  }
}