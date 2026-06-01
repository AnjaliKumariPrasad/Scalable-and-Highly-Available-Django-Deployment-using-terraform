# Scalable & Highly Available Django Deployment on AWS

## Overview

This project demonstrates the deployment of a scalable and highly available Django application on AWS using Terraform and Docker. The infrastructure is provisioned using Infrastructure as Code (IaC) principles and is designed to follow cloud architecture best practices, including network isolation, load balancing, and automated scaling.

## Architecture

### AWS Components

* Amazon VPC
* Public and Private Subnets across multiple Availability Zones
* Internet Gateway
* NAT Gateway
* Route Tables
* Security Groups
* Application Load Balancer (ALB)
* Target Groups with Health Checks
* Launch Templates
* Auto Scaling Groups (ASG)

### Application Components

* Django Web Application
* Docker Containerization
* Docker Hub Image Repository

### Infrastructure Management

* Terraform
* AWS Provider

---

## Architecture Diagram

### Auto Scaling Group

![Auto Scaling Group](image/asg.png)

### Application Load Balancer

![Application Load Balancer](image/load-balance.png)

### Target Group Health Monitoring

![Target Group](image/target-group.png)

---

## Project Structure

```text
.
├── django-app/
│   ├── app/
│   ├── core/
│   ├── Dockerfile
│   ├── requirements.txt
│   └── manage.py
│
├── terraform/
│   ├── provider.tf
│   ├── vpc.tf
│   ├── subnets.tf
│   ├── igw.tf
│   ├── nat.tf
│   ├── routes.tf
│   ├── security-groups.tf
│   ├── alb.tf
│   ├── launch-template.tf
│   ├── asg.tf
│   ├── outputs.tf
│   └── userdata.sh
│
└── image/
```

---

## Features

* Multi-AZ deployment architecture
* Infrastructure as Code using Terraform
* Dockerized Django application
* Automated instance provisioning
* Load balancing with Application Load Balancer
* Health monitoring through Target Groups
* Auto Scaling for improved availability
* Public and Private subnet architecture
* Secure network access using Security Groups

---

## Technologies Used

| Category               | Technologies              |
| ---------------------- | ------------------------- |
| Cloud                  | AWS                       |
| Infrastructure as Code | Terraform                 |
| Containerization       | Docker                    |
| Web Framework          | Django                    |
| Language               | Python                    |
| Load Balancing         | Application Load Balancer |
| Scaling                | Auto Scaling Group        |

---

## Deployment Workflow

```text
User
  ↓
Application Load Balancer
  ↓
Target Group
  ↓
Auto Scaling Group
  ↓
EC2 Instances (Private Subnets)
  ↓
Docker Container
  ↓
Django Application
```

---

## Learning Outcomes

* AWS Networking and VPC Design
* Infrastructure as Code (Terraform)
* Public and Private Subnet Architecture
* Application Load Balancing
* Auto Scaling and High Availability
* Docker-Based Application Deployment
* Cloud Infrastructure Automation
* Cloud Troubleshooting and Monitoring

---

## Future Improvements

* HTTPS using AWS Certificate Manager (ACM)
* Route 53 Domain Integration
* Amazon RDS PostgreSQL
* CI/CD Pipeline using GitHub Actions
* CloudWatch Monitoring and Dashboards
* AWS ECR Integration

---

## Author

**Anjali Kumari Prasad**

Aspiring Cloud & DevOps Engineer | AWS | Terraform | Docker | Python | Django
