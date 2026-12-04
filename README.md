# Enterprise AWS DevOps Platform (`ap-south-1`)

End-to-end production-style cloud-native platform built and verified on AWS (`ap-south-1`) covering multi-tier networking, container security, Kubernetes orchestration, DevSecOps CI/CD, observability, and serverless operations.

## Architecture & Domains Implemented
- **Remote State Foundation:** Versioned, encrypted S3 bucket + DynamoDB state locking (`LockID`).
- **3-Tier Multi-AZ VPC & Security:** Public, Private App, and Isolated DB subnets across `ap-south-1a`/`ap-south-1b`, 4 chained least-privilege Security Groups (ALB → App → RDS + Bastion), KMS-encrypted AWS Secrets Manager, and least-privilege IAM roles.
- **Configuration Management & Data Layer:** Ansible security-hardening playbook (`fail2ban`, key-only SSH) on Ubuntu Bastion + isolated Free-Tier RDS PostgreSQL (`PubliclyAccessible: false`).
- **Containerization & Registry:** Multi-stage non-root Alpine `Dockerfile` (`services/backend-api`) pushed to private immutable Amazon ECR with vulnerability scanning.
- **Orchestration (EKS + Helm):** Amazon EKS (`v1.37`) Managed Node Group deploying multi-environment Helm releases (`qa`, `staging`, `prod`) with liveness/readiness probes and HPA (`deploy/helm/backend-api`).
- **Observability & Serverless Ops:** Prometheus scraping `/metrics` cross-AZ on EKS (`observability/prometheus/prometheus-k8s.yaml`) + EventBridge-scheduled AWS Lambda FinOps/health auditor streaming JSON logs to CloudWatch.
- **DevSecOps CI/CD:** 7-stage declarative Jenkins pipeline (`ci-cd/Jenkinsfile`) integrating SonarQube, multi-stage Docker build, Trivy CVE scanning, Amazon ECR push, and atomic Helm rollback deployments.
