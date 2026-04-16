# Multi-Cloud CI/CD Platform

Production-grade CI/CD platform supporting AWS, Azure, and GCP.

## Key Metrics
- **Deploy Speed**: ↑50%
- **Failed Releases**: ↓28%
- **Critical CVEs**: 0

## Tech Stack
Jenkins · GitLab CI · ArgoCD · Kubernetes · Trivy

## Structure
- `jenkins/` — Jenkinsfile for multi-cloud pipelines
- `gitlab-ci/` — GitLab CI/CD config
- `argocd/` — ArgoCD application manifests
- `kubernetes/` — K8s deployment configs
- `security/` — Trivy scan scripts
