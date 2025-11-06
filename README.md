# Terraform ECS Node.js MongoDB

## Steps

### 1. Build and Push Docker Image
```bash
cd app
docker build -t nodejs-mongo-app .
aws ecr get-login-password --region ap-south-1 | docker login --username AWS --password-stdin <account_id>.dkr.ecr.ap-south-1.amazonaws.com
docker tag nodejs-mongo-app:latest <account_id>.dkr.ecr.ap-south-1.amazonaws.com/nodejs-mongo-repo:latest
docker push <account_id>.dkr.ecr.ap-south-1.amazonaws.com/nodejs-mongo-repo:latest
# terraform-ecs-nodejs-mongodb
