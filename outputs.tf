output "instance_public_ip" {
    description = "Public IP of the EC2 instance in the public subnet"
    value       = aws_instance.mypublic_ec2.public_ip
}