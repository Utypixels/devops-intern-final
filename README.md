cat > README.md <<'EOF'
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