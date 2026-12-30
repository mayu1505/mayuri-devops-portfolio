# Project 2: End-to-End DevSecOps CI/CD Pipeline

## Overview

This project demonstrates an automated container delivery workflow using GitHub Actions. A small static web application is packaged into a Docker image, checked with Dockerfile linting and vulnerability scanning, and published to GitHub Container Registry (GHCR) from the protected default-branch workflow.

The initial implementation focuses on repeatable CI and secure image publishing. Deployment to a runtime platform and automated rollback are future extensions; they are not claimed as completed.

## Pipeline

1. A developer opens a pull request or pushes a commit.
2. GitHub Actions checks out the source.
3. Hadolint checks Dockerfile best practices.
4. Docker builds the application image.
5. Trivy scans the image for HIGH and CRITICAL vulnerabilities.
6. On pushes to `main`, GitHub Actions authenticates to GHCR using the built-in `GITHUB_TOKEN` and publishes the image.

The workflow is stored at the repository-level path `.github/workflows/devsecops-cicd.yml`, which is the directory GitHub Actions automatically discovers.

## Tools

- Git and GitHub
- GitHub Actions
- Docker
- Hadolint
- Trivy
- GitHub Container Registry (GHCR)

## Repository structure

```text
devsecops-cicd/
├── app/
│   └── index.html
├── .dockerignore
├── Dockerfile
└── README.md
```

## Run locally

From this directory:

```bash
docker build -t devsecops-demo:local .
docker run --rm -p 8080:8080 devsecops-demo:local
```

Open `http://localhost:8080` in a browser. Stop the container with `Ctrl+C`.

## Security design

- Uses an unprivileged Nginx image and listens on port 8080.
- The workflow uses the repository-provided `GITHUB_TOKEN`; no personal access token is required for GHCR publishing.
- Package write permission is scoped to the publishing workflow.
- Trivy scans for HIGH and CRITICAL vulnerabilities and blocks the workflow when HIGH or CRITICAL findings with available fixes are detected.
- Third-party GitHub Actions are referenced by version tags in this learning implementation. Pinning actions to verified full commit SHAs is a recommended hardening step.

## Validation checklist

- [ ] Docker image builds locally.
- [ ] Application responds on port 8080.
- [ ] Hadolint passes.
- [ ] Trivy scan completes and findings are reviewed.
- [ ] Pull-request workflow passes without publishing an image.
- [ ] Push to `main` publishes an image to GHCR.
- [ ] Published image can be pulled and run.

Do not mark a check complete until its command or workflow result has been observed.

## Troubleshooting

- **Docker build fails:** Check Dockerfile syntax, base-image availability, and build context.
- **Container starts but page is unavailable:** Run `docker ps` and `docker logs <container-id>`; verify host port 8080 maps to container port 8080.
- **Hadolint fails:** Read the reported Dockerfile line and correct the relevant instruction.
- **Trivy reports vulnerabilities:** Review package, severity, and available fixed versions; update the base image or dependencies and rebuild.
- **GHCR push is denied:** Confirm the workflow has `packages: write` permission and that login uses `GITHUB_TOKEN`.
- **Image name is invalid:** GHCR image names must be lowercase; the workflow normalizes the repository owner/name.

## Cost and limitations

- GitHub Actions usage is subject to the account's plan and runner-minute limits.
- GHCR storage and data transfer may be subject to GitHub plan limits.
- This project does not deploy to AWS or Kubernetes in its initial stage, so it does not create cloud infrastructure charges.

## Future improvements

- Pin every GitHub Action to a verified full commit SHA.
- Add automated application tests and image metadata/SBOM generation.
- Add image signing and provenance verification.
- Deploy to Kubernetes or AWS after the CI and security stages are validated.
- Add deployment health checks and a tested rollback strategy.
