# ECS Fargate Deployment Project

## Overview

This project demonstrates how to containerise and deploy an application using:

- Docker
- Amazon ECR
- Amazon ECS Fargate
- Application Load Balancer (ALB)
- ACM Certificates
- HTTPS
- Custom Domain
- Terraform Infrastructure as Code

## Architecture

User
↓
Cloudflare DNS
↓
Application Load Balancer (HTTPS)
↓
ECS Fargate Service
↓
Docker Container

## Infrastructure

- ECS Fargate Cluster
- ECS Service
- ECR Repository
- Application Load Balancer
- Target Group
- ACM Certificate
- Cloudflare DNS
- Terraform

## Live Application

https://ecs.cloudtest1.uk

## Screenshots

(Add screenshots here)

### ECS Service Running

(Add screenshot)

### Target Group Healthy

(Add screenshot)

### ALB Listener

(Add screenshot)

### ACM Certificate

(Add screenshot)

## Deployment Steps

### Build Docker Image

```bash
docker build -t threat-composer .
```

### Push to ECR

```bash
docker push <ecr-repository>
```

### Deploy Infrastructure

```bash
terraform init
terraform plan
terraform apply
```

## Technologies Used

- Docker
- AWS ECS
- AWS ECR
- AWS ACM
- AWS ALB
- Terraform
- Cloudflare
## Architecture Diagram

## ECS Cluster

## Target Group Health Check

## HTTPS Configuration

## Terraform Structure

## Lessons Learned

## Live URL

https://ecs.cloudtest1.uk