# Multi-Cloud DevOps Platform — AWS, Azure & GCP

POC demonstrating multi-cloud infrastructure provisioning (AWS EKS, Azure AKS, GCP GKE), CI/CD pipeline implementation with GitHub Actions, and SQL/NoSQL database setup with Terraform. Built for the Ernest Gordon Recruitment DevOps Engineer contract.

## Architecture

```
GitHub Actions CI/CD
        │
   ┌────┴──────────────────────────┐
   │                               │
   ▼                               ▼
AWS EKS Cluster              Azure AKS Cluster
PostgreSQL (RDS)             PostgreSQL (Azure DB)
S3 Storage                   ADLS Gen2
        │
        ▼
GCP GKE Cluster
MongoDB (Atlas)
Cloud Storage
```

## Components

| Component | Technology | Purpose |
|-----------|------------|---------|
| AWS infrastructure | Terraform | EKS cluster, RDS PostgreSQL, S3 |
| Azure infrastructure | Terraform | AKS cluster, Azure DB for PostgreSQL |
| CI/CD pipeline | GitHub Actions | Build, test, multi-cloud deploy |
| SQL database | PostgreSQL (RDS + Azure) | Relational data for CRM workloads |
| NoSQL database | MongoDB Atlas | Document store for flexible schemas |
| Monitoring | Prometheus + Grafana | Cross-cloud observability |

## Repository Structure

```
ernest-gordon-multicloud-devops-poc/
├── terraform/
│   ├── main.tf                      # Root: AWS + Azure provisioning
│   ├── variables.tf
│   ├── outputs.tf
│   └── modules/
│       ├── aws_eks/                 # EKS cluster module
│       ├── azure_aks/               # AKS cluster module
│       └── databases/               # PostgreSQL + MongoDB setup
├── .github/workflows/
│   └── deploy.yml                   # CI/CD: test → build → multi-cloud deploy
├── tests/
│   └── test_infra_logic.py          # Unit tests for IaC helper logic
├── requirements.txt
└── README.md
```

## Author

Haswanth Varma Gangaraju — [github.com/haswanth-gangaraju](https://github.com/haswanth-gangaraju)
