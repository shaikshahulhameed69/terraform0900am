
#data block for subnets in the selected VPC
 data "aws_subnets" "selected_vpc" {
   filter {
     name   = "vpc-id"
     values = ["vpc-0b299f706fb2368b8"]
   }
 }

#### data block for subnets with tag Name = dev
data "aws_subnets" "selected_vpc_test" {
  filter {
    name   = "tag:Name"
    values = ["test"]
  }
}

data "aws_subnets" "selected_vpc_dev" {
  filter {
    name   = "tag:Name"
    values = ["dev"]
  }
}


resource "aws_db_subnet_group" "day_7" {
  name       = "day-7-rds"
  subnet_ids = concat(data.aws_subnets.selected_vpc_test.ids, data.aws_subnets.selected_vpc.ids)
  description = "Subnets for day-7 RDS"
}


resource "aws_security_group" "day_7" {
  name        = "day-7-rds"
  description = "MySQL RDS with no inbound access"
  vpc_id      = "vpc-0b299f706fb2368b8"
}

resource "aws_db_instance" "day_7" {
  identifier                  = "day-7-rds"
  engine                      = "mysql"
  engine_version              = "8.4"
  instance_class              = "db.t4g.micro"
  allocated_storage           = 20
  storage_type                = "gp3"
  storage_encrypted           = true
  username                    = "dbadmin"
  password                    = "Cloud123"
  #manage_master_user_password = true
  db_subnet_group_name        = aws_db_subnet_group.day_7.name
  vpc_security_group_ids      = [aws_security_group.day_7.id]
  publicly_accessible         = false
  multi_az                    = false
  backup_retention_period     = 1
  deletion_protection         = false
  skip_final_snapshot         = true
}

output "db_endpoint" {
  description = "MySQL endpoint, reachable only after inbound access is configured."
  value       = aws_db_instance.day_7.address
}


# RDS Read Replica
resource "aws_db_instance" "day_7_replica" {
  identifier          = "day-7-rds-replica"
  replicate_source_db = aws_db_instance.day_7.identifier

  instance_class      = "db.t4g.micro"

  publicly_accessible = false
  multi_az            = false

  auto_minor_version_upgrade = true

  skip_final_snapshot = true
}

# Read Replica Endpoint
output "read_replica_endpoint" {
  description = "MySQL Read Replica endpoint"
  value       = aws_db_instance.day_7_replica.address
}
