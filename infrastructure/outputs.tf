output "vpc_id" {
  value       = aws_vpc.main.id
  description = "The ID of our secure VPC"
}

output "db_endpoint" {
  value       = aws_db_instance.postgres.endpoint
  description = "The database endpoint to use in our Fargate task"
}

output "ecs_cluster_name" {
  value       = aws_ecs_cluster.main.name
  description = "The name of the Fargate cluster"
}