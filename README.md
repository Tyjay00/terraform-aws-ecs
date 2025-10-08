# Terraform AWS ECS Module 🐳

> **Enterprise-ready Terraform module for AWS ECS with auto-scaling, load balancing, and microservices architecture**

[![Terraform](https://img.shields.io/badge/Terraform-%E2%89%A5%201.3-623CE4?logo=terraform)](https://terraform.io)
[![AWS Provider](https://img.shields.io/badge/AWS%20Provider-%E2%89%A5%205.0-FF9900?logo=amazon-aws)](https://registry.terraform.io/providers/hashicorp/aws/latest)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

## 🎯 **Overview**

This Terraform module deploys a complete AWS ECS (Elastic Container Service) infrastructure with auto-scaling groups, Application Load Balancers, service discovery, and container orchestration. Ideal for microservices architectures, containerized applications, and scalable web services.

## 🚀 **Features**

### **Core Container Services**
- 🐳 **ECS Cluster** - Managed container orchestration
- 🚀 **Fargate Support** - Serverless container runtime
- 🔄 **Auto Scaling** - Dynamic capacity management
- ⚖️ **Load Balancing** - Application Load Balancer integration
- 🎯 **Service Discovery** - DNS-based service location
- 📊 **Health Checks** - Automatic service monitoring

### **Advanced Features**
- 🔒 **Security Groups** - Network-level security
- 📝 **CloudWatch Logging** - Centralized log management
- 🌐 **VPC Integration** - Private/public subnet deployment
- 🔐 **IAM Roles** - Secure task execution
- 📈 **Metrics & Alarms** - Performance monitoring
- 🚨 **Rolling Deployments** - Zero-downtime updates

## 📋 **Usage**

### **Basic Web Application**
```hcl
module "web_app_ecs" {
  source = "./terraform-aws-ecs"

  project_name = "my-web-app"
  environment  = "production"
  
  # Networking
  vpc_id               = "vpc-12345678"
  public_subnet_ids    = ["subnet-12345", "subnet-67890"]
  private_subnet_ids   = ["subnet-abcde", "subnet-fghij"]
  
  # Container Configuration
  container_image      = "nginx:latest"
  container_port       = 80
  container_cpu        = 256
  container_memory     = 512
  desired_count        = 2
  
  # Environment Variables
  environment_variables = [
    {
      name  = "ENV"
      value = "production"
    }
  ]
}
```

### **Microservices with Service Discovery**
```hcl
module "microservice_cluster" {
  source = "./terraform-aws-ecs"

  project_name = "microservices"
  environment  = "production"
  
  # Cluster Configuration
  cluster_name         = "microservices-cluster"
  vpc_id               = "vpc-12345678"
  public_subnet_ids    = ["subnet-12345", "subnet-67890"]
  private_subnet_ids   = ["subnet-abcde", "subnet-fghij"]
  
  # Multiple Services
  services = [
    {
      name           = "user-service"
      image          = "myrepo/user-service:latest"
      port           = 3000
      cpu            = 256
      memory         = 512
      desired_count  = 3
      path_pattern   = "/users/*"
    },
    {
      name           = "order-service"
      image          = "myrepo/order-service:latest"
      port           = 3001
      cpu            = 512
      memory         = 1024
      desired_count  = 2
      path_pattern   = "/orders/*"
    }
  ]
  
  # Service Discovery
  enable_service_discovery = true
  namespace_name          = "microservices.local"
  
  # Auto Scaling
  enable_auto_scaling = true
  min_capacity       = 2
  max_capacity       = 10
  target_cpu_utilization = 70
}
```

### **Production API with Database**
```hcl
module "api_service" {
  source = "./terraform-aws-ecs"

  project_name = "api-backend"
  environment  = "production"
  
  # Infrastructure
  vpc_id               = module.networking.vpc_id
  public_subnet_ids    = module.networking.public_subnet_ids
  private_subnet_ids   = module.networking.private_subnet_ids
  
  # Container Configuration
  container_image      = "mycompany/api:v1.2.3"
  container_port       = 8080
  container_cpu        = 1024
  container_memory     = 2048
  desired_count        = 5
  
  # Load Balancer
  enable_load_balancer = true
  certificate_arn      = "arn:aws:acm:us-east-1:123456789012:certificate/12345"
  domain_name          = "api.mycompany.com"
  
  # Health Checks
  health_check_path           = "/health"
  health_check_interval       = 30
  health_check_timeout        = 5
  health_check_healthy_threshold = 2
  
  # Environment Variables
  environment_variables = [
    {
      name  = "DATABASE_URL"
      value = "postgresql://user:pass@db.internal:5432/api"
    },
    {
      name  = "REDIS_URL"
      value = "redis://cache.internal:6379"
    },
    {
      name  = "LOG_LEVEL"
      value = "INFO"
    }
  ]
  
  # Secrets from AWS Secrets Manager
  secrets = [
    {
      name      = "JWT_SECRET"
      valueFrom = "arn:aws:secretsmanager:us-east-1:123456789012:secret:api-jwt-secret"
    }
  ]
  
  # Auto Scaling
  enable_auto_scaling        = true
  min_capacity              = 3
  max_capacity              = 20
  target_cpu_utilization    = 75
  target_memory_utilization = 80
  
  # Logging
  log_retention_days = 30
  
  tags = {
    Team        = "backend"
    Application = "api-service"
    CostCenter  = "engineering"
  }
}
```

### **Scheduled Jobs (ECS Tasks)**
```hcl
module "batch_processor" {
  source = "./terraform-aws-ecs"

  project_name = "data-processing"
  environment  = "production"
  
  # Task Definition Only (No Service)
  create_service = false
  
  # Task Configuration
  task_definition_family = "data-processor"
  container_image        = "mycompany/batch-processor:latest"
  container_cpu          = 2048
  container_memory       = 4096
  
  # Scheduled Execution
  enable_scheduled_task = true
  schedule_expression   = "cron(0 2 * * ? *)"  # Daily at 2 AM
  
  environment_variables = [
    {
      name  = "BATCH_SIZE"
      value = "1000"
    },
    {
      name  = "OUTPUT_BUCKET"
      value = "processed-data-bucket"
    }
  ]
}
```

## 📝 **Input Variables**

### **Required Variables**
| Name | Description | Type |
|------|-------------|------|
| `project_name` | Name of the project | `string` |
| `vpc_id` | VPC ID for ECS deployment | `string` |
| `private_subnet_ids` | Private subnet IDs | `list(string)` |

### **Container Configuration**
| Name | Description | Type | Default |
|------|-------------|------|---------|
| `container_image` | Docker image for container | `string` | `"nginx:latest"` |
| `container_port` | Port exposed by container | `number` | `80` |
| `container_cpu` | CPU units (1024 = 1 vCPU) | `number` | `256` |
| `container_memory` | Memory in MB | `number` | `512` |
| `desired_count` | Number of running tasks | `number` | `2` |

### **Load Balancer Configuration**
| Name | Description | Type | Default |
|------|-------------|------|---------|
| `enable_load_balancer` | Create Application Load Balancer | `bool` | `true` |
| `public_subnet_ids` | Public subnet IDs for ALB | `list(string)` | `[]` |
| `certificate_arn` | SSL certificate ARN | `string` | `""` |
| `domain_name` | Domain name for ALB | `string` | `""` |

### **Auto Scaling Configuration**
| Name | Description | Type | Default |
|------|-------------|------|---------|
| `enable_auto_scaling` | Enable auto scaling | `bool` | `true` |
| `min_capacity` | Minimum task count | `number` | `1` |
| `max_capacity` | Maximum task count | `number` | `10` |
| `target_cpu_utilization` | Target CPU percentage | `number` | `70` |
| `target_memory_utilization` | Target memory percentage | `number` | `80` |

### **Service Discovery**
| Name | Description | Type | Default |
|------|-------------|------|---------|
| `enable_service_discovery` | Enable service discovery | `bool` | `false` |
| `namespace_name` | Service discovery namespace | `string` | `""` |
| `service_name` | Service discovery service name | `string` | `""` |

## 📤 **Outputs**

| Name | Description |
|------|-------------|
| `cluster_id` | ECS cluster ID |
| `cluster_arn` | ECS cluster ARN |
| `service_arn` | ECS service ARN |
| `task_definition_arn` | Task definition ARN |
| `load_balancer_dns_name` | ALB DNS name |
| `load_balancer_zone_id` | ALB hosted zone ID |
| `load_balancer_arn` | ALB ARN |
| `target_group_arn` | Target group ARN |
| `security_group_id` | ECS security group ID |

## 🏗️ **Architecture**

```
                    ┌─────────────────┐
                    │   Internet      │
                    │   Gateway       │
                    └─────────┬───────┘
                              │
                    ┌─────────▼───────┐
                    │  Application    │
                    │  Load Balancer  │
                    └─────────┬───────┘
                              │
        ┌─────────────────────┼─────────────────────┐
        │                     │                     │
        ▼                     ▼                     ▼
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│   Public    │     │   Public    │     │   Public    │
│  Subnet 1   │     │  Subnet 2   │     │  Subnet 3   │
└─────────────┘     └─────────────┘     └─────────────┘
        │                     │                     │
        ▼                     ▼                     ▼
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│   Private   │     │   Private   │     │   Private   │
│  Subnet 1   │     │  Subnet 2   │     │  Subnet 3   │
│             │     │             │     │             │
│ ┌─────────┐ │     │ ┌─────────┐ │     │ ┌─────────┐ │
│ │ECS Task │ │     │ │ECS Task │ │     │ │ECS Task │ │
│ │Container│ │     │ │Container│ │     │ │Container│ │
│ └─────────┘ │     │ └─────────┘ │     │ └─────────┘ │
└─────────────┘     └─────────────┘     └─────────────┘
        │                     │                     │
        └─────────────────────┼─────────────────────┘
                              │
                    ┌─────────▼───────┐
                    │   RDS/ElastiCache│
                    │   (Database)     │
                    └─────────────────┘
```

## 🔒 **Security Best Practices**

### **Network Security**
- 🌐 **VPC Isolation** - Private subnet deployment
- 🔒 **Security Groups** - Restricted port access
- 🚫 **No Direct Internet** - ALB proxy only
- 🔐 **IAM Roles** - Task-specific permissions

### **Container Security**
- 🐳 **Image Scanning** - Vulnerability assessment
- 🔑 **Secrets Management** - AWS Secrets Manager
- 📊 **Runtime Monitoring** - CloudWatch Container Insights
- 🔒 **Read-only Filesystem** - Immutable containers

### **Access Control**
- 🎯 **Least Privilege** - Minimal IAM permissions
- 🔐 **Task Roles** - Service-specific access
- 📜 **Execution Roles** - ECS agent permissions
- 🛡️ **Resource Policies** - Cross-service security

## 💰 **Cost Optimization**

### **Pricing Models**
- **Fargate**: $0.04048 per vCPU/hour + $0.004445 per GB/hour
- **EC2**: Instance costs + management overhead
- **Data Transfer**: $0.09 per GB outbound

### **Cost-Saving Strategies**
- 🎯 **Right-sizing** - Optimize CPU/memory allocation
- 📊 **Auto Scaling** - Scale based on demand
- 🕒 **Spot Instances** - Up to 90% savings for fault-tolerant workloads
- 📈 **Reserved Capacity** - Long-term commitments

## 🧪 **Examples**

Check the [examples](examples/) directory for complete implementations:

- **[Simple Web App](examples/simple-web-app/)** - Basic containerized application
- **[Microservices](examples/microservices/)** - Multi-service architecture
- **[API Gateway Integration](examples/api-gateway/)** - REST API backend
- **[Blue-Green Deployment](examples/blue-green/)** - Zero-downtime deployments

## 🔧 **Requirements**

| Name | Version |
|------|---------|
| terraform | >= 1.3.0 |
| aws | >= 5.0 |

## 🧪 **Testing**

```bash
# Validate Terraform configuration
terraform validate

# Security scan
tfsec .

# Container health check
curl http://load-balancer-dns/health

# Load testing
ab -n 1000 -c 10 http://load-balancer-dns/
```

## 📊 **Monitoring & Alerting**

### **Built-in Metrics**
- 🚀 **Service Utilization** - CPU/Memory usage
- 🔄 **Task Health** - Running/stopped tasks
- ⚖️ **Load Balancer** - Request count and latency
- 🚨 **Error Rates** - 4xx/5xx responses

### **Custom Alarms**
```hcl
# High CPU utilization alarm
resource "aws_cloudwatch_metric_alarm" "high_cpu" {
  alarm_name          = "${var.project_name}-high-cpu"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/ECS"
  period              = "300"
  statistic           = "Average"
  threshold           = "80"
  alarm_description   = "ECS service CPU utilization is too high"
  
  dimensions = {
    ServiceName = aws_ecs_service.main.name
    ClusterName = aws_ecs_cluster.main.name
  }
}
```

## 🔄 **CI/CD Integration**

### **GitHub Actions Example**
```yaml
name: Deploy to ECS
on:
  push:
    branches: [main]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - name: Deploy to ECS
        run: |
          aws ecs update-service \
            --cluster ${{ env.CLUSTER_NAME }} \
            --service ${{ env.SERVICE_NAME }} \
            --force-new-deployment
```

## 🤝 **Contributing**

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/container-optimization`)
3. Commit your changes (`git commit -m 'Add container optimization'`)
4. Push to the branch (`git push origin feature/container-optimization`)
5. Open a Pull Request

## 📄 **License**

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🏆 **Related Modules**

- **[terraform-aws-networking](../terraform-aws-networking)** - VPC and subnets
- **[terraform-aws-rds](../terraform-aws-rds)** - Database integration
- **[terraform-aws-cloudwatch](../terraform-aws-cloudwatch)** - Monitoring setup
- **[terraform-aws-route53](../terraform-aws-route53)** - DNS management

---

**🐳 Built for enterprise container orchestration**

> *This module demonstrates advanced ECS architecture patterns and containerization expertise suitable for production microservices environments.*