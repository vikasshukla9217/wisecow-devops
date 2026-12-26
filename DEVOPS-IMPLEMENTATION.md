# Wisecow DevOps Project

## Project Overview

This project demonstrates containerization and deployment of the Wisecow application using Docker and Kubernetes. It also includes a GitHub Actions CI/CD pipeline and Bash scripts for system and application health monitoring.

## Technologies Used

- Linux
- Bash Scripting
- Docker
- Kubernetes
- Kind
- NGINX Ingress Controller
- Git and GitHub
- GitHub Actions
- GitHub Container Registry (GHCR)
- TLS/HTTPS

## Project Features

### 1. Docker Containerization

- Created a Dockerfile using Ubuntu 24.04 as the base image.
- Installed application dependencies such as `fortune-mod`, `cowsay`, and `netcat-openbsd`.
- Exposed application port `4499`.
- Configured the container to start the Wisecow application.

Build the Docker image:

```bash
docker build -t wisecow:v1 .
```

Run the container:

```bash
docker run -d -p 4499:4499 --name wisecow wisecow:v1
```

### 2. Kubernetes Deployment

- Created a Kubernetes Deployment with two replicas.
- Configured a Kubernetes NodePort Service.
- Used NGINX Ingress Controller to route external traffic to the application.
- Configured the application to use port `4499`.

Apply the Kubernetes manifests:

```bash
kubectl apply -f kubernetes/deployment.yaml
kubectl apply -f kubernetes/service.yaml
```

Check the resources:

```bash
kubectl get deployments
kubectl get pods
kubectl get services
kubectl get ingress
```

### 3. TLS Configuration

Configured HTTPS access using NGINX Ingress Controller and a TLS secret.

- Configured the Ingress hostname as `wisecow.local`.
- Created a Kubernetes TLS secret using the certificate and private key.
- Enabled HTTPS access.
- Configured HTTP-to-HTTPS redirection.

Create the TLS secret:

```bash
kubectl create secret tls wisecow-tls \
  --cert=wisecow/tls/tls.crt \
  --key=wisecow/tls/tls.key
```

The private key should not be committed to GitHub.

### 4. GitHub Actions CI/CD Pipeline

Created a GitHub Actions workflow to automate image building and deployment.

**Build and Push:**
- Triggers on pushes and pull requests.
- Builds the Docker image using Docker Buildx.
- Pushes the image to GitHub Container Registry (GHCR) on push events.
- Tags images using `latest` and the commit SHA.

**Deployment:**
- Uses a self-hosted Linux runner.
- Updates the Kubernetes Deployment with the newly built image.
- Checks the Kubernetes rollout status.

Workflow file:

```text
.github/workflows/wisecow-ci.yaml
```

### 5. Bash Scripting

Two Bash scripts are included to monitor system and application health.

#### System Health Monitoring

File: `scripts/system-health.sh`

The script checks:

- CPU usage
- Memory usage
- Disk usage
- Number of running processes

It compares the metrics against predefined thresholds and displays warning messages when a threshold is exceeded.

Default thresholds:

| Metric | Threshold |
|---|---:|
| CPU Usage | 80% |
| Memory Usage | 80% |
| Disk Usage | 80% |
| Running Processes | 300 |

Run the script:

```bash
chmod +x scripts/system-health.sh
./scripts/system-health.sh
```

#### Application Health Checker

File: `scripts/app-health-check.sh`

The script checks application availability using HTTP status codes.

- HTTP 200: Application is UP.
- Other HTTP status codes: Application is DOWN.
- Connection failure or timeout: Application is DOWN.
- Supports HTTPS testing with a self-signed certificate.

Run the script:

```bash
chmod +x scripts/app-health-check.sh
./scripts/app-health-check.sh
```

The default endpoint is `https://localhost`, with the Ingress Host header set to `wisecow.local`.

To check another endpoint:

```bash
./scripts/app-health-check.sh https://localhost
```

### 6. Project Structure

```text
wisecow-devops/
│
├── .github/
│   └── workflows/
│       └── wisecow-ci.yaml
│
├── kubernetes/
│   ├── deployment.yaml
│   └── service.yaml
│
├── scripts/
│   ├── system-health.sh
│   └── app-health-check.sh
│
├── wisecow/
│   ├── kubernetes/
│   │   └── ingress.yaml
│   └── tls/
│       └── tls.crt
│
├── Dockerfile
├── wisecow.sh
├── README.md
└── .gitignore
```

## Conclusion

This project covers containerization, Kubernetes deployment, service exposure, TLS configuration, CI/CD automation, and Bash-based system and application health monitoring.
