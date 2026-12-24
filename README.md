# DevOps Intern Final Assessment

## 1. Project Overview

This project demonstrates an end-to-end DevOps deployment workflow using a containerised NGINX web application.

The assessment covers application development, Linux scripting, Docker containerisation, automated CI/CD, container registry publishing, orchestration, service discovery, and monitoring.

## 2. Technologies and Tools

### Currently implemented
- Ubuntu Server 24.04 LTS
- Git and GitHub
- Bash scripting
- NGINX 1.28 Alpine
- Docker

### Planned
- GitHub Actions
- GitHub Container Registry (GHCR)
- HashiCorp Nomad
- Consul
- Grafana Loki
- Promtail
- Grafana

## 3. Project Structure

```text
devops-intern-final/
├── app/
│   └── index.html
├── scripts/
│   ├── healthcheck.sh
│   └── sysinfo.sh
├── docker/
├── nomad/
├── observability/
├── evidence/
├── .dockerignore
├── Dockerfile
└── README.md
## CI/CD Pipeline

The project uses GitHub Actions to automate code validation, Docker image building, testing, and publishing.

### Pipeline stages

1. **Lint:** ShellCheck validates shell scripts, while Hadolint checks the Dockerfile.
2. **Build:** Docker builds the NGINX application image.
3. **Test:** The pipeline tests the health endpoint, verifies non-root execution, and checks that the image is below 60 MB.
4. **Publish:** Successful builds pushed to the main branch are published to GitHub Container Registry (GHCR).

### Container Registry

Published images use this naming format:

`ghcr.io/utypixels/devops-intern-final:latest`

Images are also tagged with their Git commit SHA.

### Workflow file

`.github/workflows/ci-cd.yml`
