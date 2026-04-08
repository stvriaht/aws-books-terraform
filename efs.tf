resource "aws_security_group" "efs_sg" {
  name   = "efs-sg"
  vpc_id = aws_vpc.main.id

  ingress {
    from_port       = 2049
    to_port         = 2049
    protocol        = "tcp"
    security_groups = [aws_security_group.ec2_sg.id]
  }

  tags = {
    Name = "efs-sg"
  }
}

resource "aws_efs_file_system" "app_logs" {
  creation_token = "app-logs-efs"
  encrypted      = false

  tags = {
    Name = "lks-efs"
  }
}

resource "aws_efs_mount_target" "mt_private_1" {
  file_system_id  = aws_efs_file_system.app_logs.id
  subnet_id       = aws_subnet.private_1.id
  security_groups = [aws_security_group.efs_sg.id]
}

resource "aws_efs_mount_target" "mt_private_2" {
  file_system_id  = aws_efs_file_system.app_logs.id
  subnet_id       = aws_subnet.private_2.id
  security_groups = [aws_security_group.efs_sg.id]
}
