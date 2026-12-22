# Go Web App — Automated DevOps & GitOps Deployment

A Go-based web application deployed using a modern DevOps workflow with Docker, Kubernetes, Helm, GitHub Actions, Argo CD, and AWS EKS.

This project demonstrates how to automate application builds, container image publishing, Kubernetes deployments, and GitOps-based delivery.

## Project Overview

The application is written in Go using the standard `net/http` package. It serves a website on port `8080`.

I extended the application with containerization, CI/CD automation, Kubernetes orchestration, and GitOps deployment practices.

## Architecture

```text
       Developer
           |
           v
      GitHub Repository
           |
           v
     GitHub Actions
       CI/CD Pipeline
           |
           v
       Docker Build
           |
           v
        Docker Hub
           |
           v
   Update Helm Image Tag
           |
           v
        GitHub
           |
           v
        Argo CD
       GitOps Sync
           |
           v
        AWS EKS
       Kubernetes
           |
           v
      NGINX Ingress
           |
           v
      Go Web Application
```

## Technology Stack

| Category             | Technologies             |
| -------------------- | ------------------------ |
| Application          | Go, net/http             |
| Containerization     | Docker                   |
| Container Registry   | Docker Hub               |
| CI/CD                | GitHub Actions           |
| Orchestration        | Kubernetes               |
| Deployment Packaging | Helm                     |
| GitOps               | Argo CD                  |
| Cloud Platform       | AWS EKS                  |
| Ingress              | NGINX Ingress Controller |
| Version Control      | Git, GitHub              |

## DevOps Implementations

### 1. Docker Containerization

- Created a Dockerfile for the Go application.
- Built and published container images to Docker Hub.
- Used Git commit SHA tags for image versioning.

### 2. CI/CD with GitHub Actions

- Automated application image builds.
- Automated Docker Hub image publishing.
- Updated the Helm chart image tag following successful image publishing.

### 3. Kubernetes Deployment

- Created Kubernetes Deployment and Service configurations.
- Deployed the Go application on AWS EKS.
- Configured application networking through Kubernetes Services.

### 4. Helm

- Packaged Kubernetes resources using a Helm chart.
- Managed deployment configuration through `values.yaml`.
- Used Helm templates for reusable Kubernetes manifests.

### 5. GitOps with Argo CD

- Connected Argo CD to the GitHub repository.
- Configured the Helm chart as the application source.
- Used Git-based configuration synchronization to manage Kubernetes deployments.

### 6. Ingress

- Installed and configured NGINX Ingress Controller.
- Configured external HTTP access through an AWS Load Balancer.
- Routed browser requests to the Go application.

## Run Locally

### Prerequisites

- Go installed
- Git installed

### Clone the repository

```bash
git clone https://github.com/SnehaJana24/go-web-app.git
cd go-web-app
```

### Run the application

```bash
go run main.go
```

Open:

```text
http://localhost:8080/courses
```

## Project Structure

```text
go-web-app/
├── .github/
│   └── workflows/
│       └── ci.yaml
├── helm/
│   └── go-web-app-chart/
│       ├── templates/
│       ├── Chart.yaml
│       └── values.yaml
├── k8s/
│   └── manifests/
├── static/
│   └── images/
├── Dockerfile
├── main.go
└── README.md
```

## Key Learning Outcomes

- Building automated CI/CD pipelines.
- Containerizing Go applications.
- Managing Kubernetes workloads.
- Packaging applications with Helm.
- Implementing GitOps using Argo CD.
- Deploying applications on AWS EKS.
- Troubleshooting Kubernetes scheduling and networking issues.

## Author

**Sneha Jana**

DevOps & Cloud Engineering Enthusiast

- GitHub: [SnehaJana24](https://github.com/SnehaJana24)
- LinkedIn: [Sneha Jana](https://linkedin.com/in/snehajana/)

## Acknowledgements

This project was developed as a hands-on learning project, with inspiration and learning resources from Abhishek Veeramalla.
