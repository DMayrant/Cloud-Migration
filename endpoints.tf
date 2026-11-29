#####################################
# SSM VPC ENDPOINT
#####################################

resource "aws_vpc_endpoint" "ssm" {
  vpc_id              = aws_vpc.migration.id
  service_name        = "com.amazonaws.${var.aws_region}.ssm"
  vpc_endpoint_type   = "Interface"
  subnet_ids          = [aws_subnet.private.id]
  security_group_ids  = [aws_security_group.ssm_endpoints.id]
  private_dns_enabled = true

  tags = {
    Name = "ssm-endpoint"
  }
}


#####################################
# EC2 MESSAGES VPC ENDPOINT
#####################################

resource "aws_vpc_endpoint" "ec2messages" {
  vpc_id              = aws_vpc.migration.id
  service_name        = "com.amazonaws.${var.aws_region}.ec2messages"
  vpc_endpoint_type   = "Interface"
  subnet_ids          = [aws_subnet.private.id]
  security_group_ids  = [aws_security_group.ssm_endpoints.id]
  private_dns_enabled = true

  tags = {
    Name = "ec2messages-endpoint"
  }
}


#####################################
# SSM MESSAGES VPC ENDPOINT
#####################################

resource "aws_vpc_endpoint" "ssmmessages" {
  vpc_id              = aws_vpc.migration.id
  service_name        = "com.amazonaws.${var.aws_region}.ssmmessages"
  vpc_endpoint_type   = "Interface"
  subnet_ids          = [aws_subnet.private.id]
  security_group_ids  = [aws_security_group.ssm_endpoints.id]
  private_dns_enabled = true

  tags = {
    Name = "ssmmessages-endpoint"
  }
}

################
# MGN endpoint
################

resource "aws_vpc_endpoint" "mgn" {
  vpc_id              = aws_vpc.migration.id
  service_name        = "com.amazonaws.${var.aws_region}.mgn"
  vpc_endpoint_type   = "Interface"
  subnet_ids          = [aws_subnet.mgn_staging.id]
  security_group_ids  = [aws_security_group.mgn_endpoint.id]
  private_dns_enabled = true

  tags = {
    Name = "mgn-endpoint"
  }
}
