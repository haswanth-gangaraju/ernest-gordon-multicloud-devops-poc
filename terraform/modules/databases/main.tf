variable "environment" {}
variable "aws_vpc_id" {}
variable "aws_subnet_ids" { type = list(string); default = [] }
variable "azure_rg_name" {}
variable "azure_location" {}
variable "db_password_secret" { default = "" }

# AWS RDS PostgreSQL
resource "aws_db_subnet_group" "postgres" {
  name       = "postgres-${var.environment}"
  subnet_ids = var.aws_subnet_ids
}

resource "aws_db_instance" "postgres" {
  identifier             = "postgres-${var.environment}"
  engine                 = "postgres"
  engine_version         = "15.4"
  instance_class         = "db.t3.micro"
  allocated_storage      = 20
  storage_encrypted      = true
  username               = "dbadmin"
  manage_master_user_password = true
  db_subnet_group_name   = aws_db_subnet_group.postgres.name
  skip_final_snapshot    = true
  backup_retention_period = 7
  deletion_protection    = false

  tags = { Environment = var.environment, Engine = "PostgreSQL" }
}

# Azure Database for PostgreSQL
resource "azurerm_postgresql_flexible_server" "postgres" {
  name                   = "pg-${var.environment}-devops"
  resource_group_name    = var.azure_rg_name
  location               = var.azure_location
  version                = "15"
  sku_name               = "B_Standard_B1ms"
  storage_mb             = 32768
  backup_retention_days  = 7
  geo_redundant_backup_enabled = false
  administrator_login    = "dbadmin"
  administrator_password = "ChangeMe!2024"  # In production: use Key Vault reference
}
