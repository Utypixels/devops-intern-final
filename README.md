# DevOps Intern Final Assessment

[![CI/CD Pipeline](https://github.com/Utypixels/devops-intern-final/actions/workflows/ci-cd.yml/badge.svg)](https://github.com/Utypixels/devops-intern-final/actions/workflows/ci-cd.yml)

## 1. Project Overview

This project demonstrates an end-to-end DevOps deployment workflow using a containerised NGINX web application.

It covers application development, Linux scripting, Docker containerisation, automated CI/CD, container registry publishing, workload orchestration, service discovery, and centralised log collection.

The application is deployed using HashiCorp Nomad, with Consul providing service registration and health checks. Grafana Loki and Promtail are used for log collection, with Grafana providing the monitoring interface.

## 2. Technologies and Tools

- Ubuntu Server 24.04 LTS
- Git and GitHub
- Bash scripting
- NGINX 1.28 Alpine
- Docker
- GitHub Actions
- GitHub Container Registry (GHCR)
- HashiCorp Nomad
- HashiCorp Consul
- Grafana Loki 3.5.0
- Promtail 3.5.0
- Grafana 11.6.0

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
│   └── nginx.nomad
├── observability/
│   ├── loki-config.yaml
│   ├── promtail-config.yaml
│   ├── docker-compose.yml
│   └── grafana/
│       └── provisioning/
│           └── datasources/
│               └── loki.yaml
├── evidence/
├── .github/
│   └── workflows/
│       └── ci-cd.yml
├── .dockerignore
├── Dockerfile
└── README.md
```

## 4. Linux Administration and Bash Scripts

Two Bash scripts were developed to support basic system administration and application health verification.

### System information

`scripts/sysinfo.sh`

Displays:
- Hostname
- Operating system
- Kernel version
- System architecture
- Uptime
- Current user
- Disk usage
- Memory usage

Run:

```bash
bash scripts/sysinfo.sh
```

### Application health check

`scripts/healthcheck.sh`

Checks whether the application health endpoint is responding successfully.

Run:

```bash
bash scripts/healthcheck.sh
```

Default endpoint:

```text
http://127.0.0.1:8080/healthz
```

The scripts use strict Bash settings and were validated using ShellCheck.

## 5. Docker Containerisation

The NGINX application is packaged using a custom Dockerfile based on:

```text
nginx:1.28-alpine
```

The container:
- Runs as a non-root user.
- Serves the web application on port 8080.
- Exposes a `/healthz` health endpoint.
- Supports a build identifier through `BUILD_SHA`.
- Includes a Docker health check.

### Build the image

```bash
docker build -t devops-intern-final:1.0 .
```

### Run the container

```bash
docker run -d \
  --name devops-intern-nginx \
  -p 8080:8080 \
  devops-intern-final:1.0
```

### Test the application

Open:

```text
http://localhost:8080/
```

Health endpoint:

```text
http://localhost:8080/healthz
```

The image was verified to be below the assessment's 60 MB size limit.

## 6. CI/CD Pipeline

GitHub Actions automates code validation, Docker image building, application testing, and image publishing.

### Pipeline stages

1. **Lint:** ShellCheck validates Bash scripts, while Hadolint checks the Dockerfile.
2. **Build:** Docker builds the NGINX application image.
3. **Test:** The workflow tests the health endpoint, verifies non-root execution, and checks that the image is below 60 MB.
4. **Publish:** Successful builds pushed to the `main` branch are published to GitHub Container Registry.

### Container Registry

Published image:

```text
ghcr.io/utypixels/devops-intern-final:latest
```

Images are also tagged using their Git commit SHA.

### Workflow file

```text
.github/workflows/ci-cd.yml
```

The GitHub Actions workflow completed its linting and build-test stages, and the container image was successfully published to GHCR.

## 7. Container Orchestration with HashiCorp Nomad

HashiCorp Nomad manages the deployment of the NGINX application.

The deployment configuration is located at:

```text
nomad/nginx.nomad
```

The Nomad job:
- Deploys the NGINX container using the GHCR image.
- Maintains one desired application allocation.
- Uses dynamic host port mapping.
- Defines restart and rescheduling policies.
- Includes deployment health and update settings.

### Deploy the application

```bash
nomad job run nomad/nginx.nomad
```

### Check deployment status

```bash
nomad job status devops-intern-nginx
```

The application was successfully deployed with one healthy allocation.

## 8. Service Discovery with HashiCorp Consul

Consul provides service registration and health monitoring for the Nomad-managed NGINX application.

The service is registered as:

```text
devops-intern-nginx
```

An HTTP health check monitors:

```text
/healthz
```

### Check registered services

```bash
consul catalog services
```

### Check service health

```bash
curl -sS \
  http://127.0.0.1:8500/v1/health/checks/devops-intern-nginx \
  | python3 -m json.tool
```

The NGINX health check returned a passing status with HTTP 200 OK.

## 9. Observability and Log Collection

The observability stack consists of Grafana Loki, Promtail, and Grafana.

Docker Compose configuration:

```text
observability/docker-compose.yml
```

### Components

- **Loki:** Stores and provides query access to application logs.
- **Promtail:** Collects Docker container logs and forwards them to Loki.
- **Grafana:** Provides the monitoring interface and Loki data source.

### Start the observability stack

```bash
docker compose -f observability/docker-compose.yml up -d
```

### Check container status

```bash
docker compose -f observability/docker-compose.yml ps
```

### Stop the observability stack

```bash
docker compose -f observability/docker-compose.yml down
```

### Query NGINX logs in Loki

The following LogQL query retrieves NGINX logs:

```logql
{job="nginx"}
```

Example API query:

```bash
curl -G -sS \
  "http://127.0.0.1:3100/loki/api/v1/query_range" \
  --data-urlencode 'query={job="nginx"}' \
  --data-urlencode 'limit=10' \
  | python3 -m json.tool
```

**Verification result:** Loki successfully returned NGINX access logs, including successful requests to `/` and `/healthz`. Promtail successfully forwarded the logs to Loki.

### Current limitation

Log collection and Loki querying were verified successfully. A fully developed Grafana NGINX dashboard and dashboard-level validation remain outstanding.

## 10. Evidence and Screenshots

Project screenshots and implementation evidence are maintained in:

```text
evidence/
```

Evidence covers the relevant implementation stages, including:

- Git and GitHub repository setup.
- Linux scripts and validation.
- Docker image build and container execution.
- GitHub Actions pipeline execution.
- GHCR image publishing.
- Nomad deployment and healthy allocation.
- Consul service registration and health checks.
- Observability containers and Loki log queries.

## 11. Troubleshooting and Known Limitations

- Nomad and Consul were configured as a single-node laboratory deployment.
- Nomad bootstrap mode is enabled for this assessment environment.
- Mutual TLS (mTLS) was not configured.
- The observability stack successfully collects and queries NGINX logs, but a completed Grafana dashboard remains outstanding.
- Internal monitoring and orchestration services are bound to local interfaces and are not intended to be exposed publicly in this laboratory configuration.

These settings are suitable for demonstrating the assessment workflow but require additional security and availability configuration before production use.

## 12. Conclusion

This project demonstrates a practical DevOps workflow, from source-code management and Linux scripting through containerisation, automated CI/CD, container registry publishing, orchestration, service discovery, and centralised log collection.

It brings together multiple DevOps tools in a working deployment environment and demonstrates how automated delivery and infrastructure tooling support application deployment and operations.
