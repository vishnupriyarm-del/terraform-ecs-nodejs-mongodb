resource "aws_ecs_cluster" "main" {
  name = "nodejs-cluster"
}

resource "aws_ecs_task_definition" "app_task" {
  family                   = "nodejs-task"
  network_mode              = "awsvpc"
  requires_compatibilities  = ["EC2"]
  cpu                       = "256"
  memory                    = "512"

  container_definitions = jsonencode([
    {
      name  = "nodejs-container",
      image = aws_ecr_repository.nodejs_repo.repository_url,
      portMappings = [{ containerPort = 3000 }],
      environment = [
        {
          name  = "MONGO_URI",
          value = var.mongo_connection_string
        }
      ]
    }
  ])
}
