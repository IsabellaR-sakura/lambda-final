#!/bin/bash

# VARIABLES
AWS_REGION="us-east-2"
AWS_ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
REPOSITORY_NAME="lambda-final"
IMAGE_NAME="lambda-final"

echo "Construyendo imagen Docker..."

docker build -t $IMAGE_NAME .

docker tag $IMAGE_NAME:latest $AWS_ACCOUNT_ID.dkr.ecr.$AWS_REGION.amazonaws.com/$REPOSITORY_NAME:latest

echo "Creando repositorio ECR..."

aws ecr create-repository \
    --repository-name $REPOSITORY_NAME \
    --region $AWS_REGION

echo "Login en ECR..."

aws ecr get-login-password --region $AWS_REGION | docker login --username AWS --password-stdin $AWS_ACCOUNT_ID.dkr.ecr.$AWS_REGION.amazonaws.com

echo "Subiendo imagen..."

docker push $AWS_ACCOUNT_ID.dkr.ecr.$AWS_REGION.amazonaws.com/$REPOSITORY_NAME:latest

echo "Proceso completado"
