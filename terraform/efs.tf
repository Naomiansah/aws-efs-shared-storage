# Create Amazon EFS file system
resource "aws_efs_file_system" "shared" {
  creation_token = "efs-demo-shared-storage"
  encrypted      = true

  tags = {
    Name = "efs-demo-shared-storage"
  }
}

# EFS mount target in public subnet 1
resource "aws_efs_mount_target" "public_1" {
  file_system_id  = aws_efs_file_system.shared.id
  subnet_id       = aws_subnet.public_1.id
  security_groups = [aws_security_group.efs_sg.id]
}

# EFS mount target in public subnet 2
resource "aws_efs_mount_target" "public_2" {
  file_system_id  = aws_efs_file_system.shared.id
  subnet_id       = aws_subnet.public_2.id
  security_groups = [aws_security_group.efs_sg.id]
}