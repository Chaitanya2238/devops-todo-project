# DevOps Todo Project

A simple Todo application demonstrating a complete DevOps pipeline including containerization, CI/CD, infrastructure as code, and configuration management.

## Project Overview

This project demonstrates a full DevOps workflow using:

- **Application**: Python Flask web application
- **Containerization**: Docker
- **CI/CD**: Jenkins pipeline
- **Infrastructure as Code**: Terraform with AWS
- **Configuration Management**: Ansible
- **Monitoring**: Basic health check scripts

## Architecture

```
┌─────────────┐    ┌─────────────┐    ┌─────────────┐    ┌─────────────┐
│  Developer  │───►│   Jenkins   │───►│  Docker Hub │───►│  AWS EC2    │
│  (Code)     │    │   (CI/CD)   │    │  (Registry) │    │  (Hosting)  │
└─────────────┘    └─────────────┘    └─────────────┘    └─────────────┘
       ▲                  ▲                                     ▲
       │                  │                                     │
       │                  │                                     │
       │                  │                                     │
       ▼                  ▼                                     ▼
┌─────────────┐    ┌─────────────┐                    ┌─────────────┐
│   GitHub    │    │  Terraform  │                    │   Ansible   │
│ (Version    │    │  (IaC)      │                    │  (Config)   │
│  Control)   │    │             │                    │             │
└─────────────┘    └─────────────┘                    └─────────────┘
```

## Setup Instructions

### Prerequisites

- Docker and Docker Compose
- AWS CLI configured with appropriate credentials
- Terraform
- Ansible
- Git

### Local Development

1. Clone the repository:
   ```
   git clone https://github.com/Chaitanya2238/devops-todo-project.git
   ```

2. Start the application using Docker Compose:
   ```
   docker-compose up
   ```

3. Access the application at http://localhost:5000

### CI/CD Pipeline

The project includes a Jenkins pipeline that:

1. Checks out code from GitHub
2. Builds a Docker image
3. Pushes the image to Docker Hub
4. Deploys the application using Ansible

### Infrastructure Setup

1. Navigate to the terraform directory:
   ```
   cd terraform
   ```

2. Initialize Terraform:
   ```
   terraform init
   ```

3. Apply the configuration:
   ```
   terraform apply
   ```

4. Note the output IP address for use in Ansible deployment

### Deployment

1. Update the Ansible inventory with your EC2 instance IP:
   ```
   vim ansible/inventory.ini
   ```

2. Run the Ansible playbook:
   ```
   ansible-playbook ansible/playbook.yml -i ansible/inventory.ini
   ```

## Maintenance

### Monitoring

Run the monitoring script to check application health:
```
./monitor-app.sh
```

### Backups

Run the backup script to create data backups:
```
./backup-data.sh
```

## Security Considerations

- SSH access is restricted to specific IP addresses in Terraform
- Debug mode is disabled in the production Flask application
- HTTPS should be implemented for production use

## Contributing

1. Fork the repository
2. Create a feature branch
3. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.
