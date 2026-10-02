output "instance_id" {
    value = aws_instance.this.id
}

output "instance_arn" {
    value = aws_instance.this.arn
}

output "private_ip" {
    value = aws_instance.this.private_ip
}

output "public_ip" {
    value = try(aws_eip.eip[0].public_ip, aws_instance.this.public_ip)
}

output "private_dns" {
    value = aws_instance.this.private_dns
}

output "id_security_group_ec2" {
    value = aws_security_group.security_group_ec2.id
}

output "eip_id" {
    value = try(aws_eip.eip[0].id, null)
}

output "eip_allocation_id" {
    value = try(aws_eip.eip[0].allocation_id, null)
}

output "git_repo_url" {
    description = "URL de clonado con token (github o gitlab)"
    value       = local.git_repo_url
    sensitive   = true
}

output "s3_bucket_id" {
    value = try(aws_s3_bucket.codepipeline_bucket[0].id, null)
}

output "s3_bucket_arn" {
    value = try(aws_s3_bucket.codepipeline_bucket[0].arn, null)
}
