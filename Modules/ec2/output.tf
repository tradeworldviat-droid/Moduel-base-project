output "instance_ids" {
  value = aws_instance.myserver[*].id
}

output "public_ips" {
  value = aws_instance.myserver[*].public_ip
}

output "private_ips" {
  value = aws_instance.myserver[*].private_ip
}