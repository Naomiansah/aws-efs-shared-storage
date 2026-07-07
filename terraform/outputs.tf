output "ec2_1_public_ip" {
  value = aws_instance.ec2_1.public_ip
}

output "ec2_2_public_ip" {
  value = aws_instance.ec2_2.public_ip
}

output "efs_file_system_id" {
  value = aws_efs_file_system.shared.id
}

output "ssh_ec2_1" {
  value = "ssh -i your-key.pem ec2-user@${aws_instance.ec2_1.public_ip}"
}

output "ssh_ec2_2" {
  value = "ssh -i your-key.pem ec2-user@${aws_instance.ec2_2.public_ip}"
}