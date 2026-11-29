#########################
# Migrated Linux Servers
#########################

/*
locals {
  migration_subnet_ids = [
    aws_subnet.mgn_staging.id,
    aws_subnet.mgn_cutover.id
  ]
}

resource "aws_instance" "migration_server" {
  count = length(local.migration_subnet_ids)

  ami           = var.migration_ami_id
  instance_type = var.instance_type
  subnet_id     = local.migration_subnet_ids[count.index]

  vpc_security_group_ids = [
    aws_security_group.migration_workload.id
  ]

  iam_instance_profile        = aws_iam_instance_profile.ec2_profile.name
  associate_public_ip_address = false

  tags = {
    Name        = "migration-server-${count.index + 1}"
    Environment = "production"
    Role        = "migrated-workload"
  }
} 
*/