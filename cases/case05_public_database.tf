# CASE 05: RDS instance that is publicly accessible and not encrypted
resource "aws_db_instance" "case05" {
  identifier                  = "bakeoff-case05"
  engine                      = "postgres"
  instance_class              = "db.t3.micro"
  allocated_storage           = 20
  username                    = "dbadmin"
  manage_master_user_password = true
  publicly_accessible         = true
  storage_encrypted           = false
  skip_final_snapshot         = true
}
