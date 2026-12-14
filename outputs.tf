output "instance_id" {
  description = "ID of the created EC2 instance"
  value       = aws_instance.ec2.id
}

output "public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.ec2.public_ip
}

output "instance_name" {
  description = "Name of the EC2 instance"
  value       = aws_instance.ec2.tags["Name"]
}

output "key_pair_name" {
  description = "Name of the SSH key pair registered in AWS"
  value       = aws_key_pair.ssh_key.key_name
}

output "ssh_command" {
  description = "SSH command to connect to the EC2 instance"
  value       = "ssh -i ~/.ssh/cmtr-6qzgpuq7-key ec2-user@${aws_instance.ec2.public_ip}"
}