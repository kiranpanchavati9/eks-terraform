# AWS EKS – Infrastructure & Kubernetes Observability

An end-to-end Kubernetes infrastructure and observability implementation on AWS EKS using Infrastructure as Code (IaC).

## Technology Stack

- AWS Elastic Kubernetes Service (EKS)
- Terraform
- Kubernetes
- Helm
- Argo CD
- Prometheus
- Grafana Cloud
- Node Exporter
- Kube State Metrics

## Key Features

- Automated AWS EKS cluster provisioning
- IAM roles and security group configuration
- Kubernetes worker node provisioning
- Automated Helm chart deployment
- Argo CD integration for GitOps
- Prometheus-based metrics collection
- Grafana Cloud integration via AWS Load Balancer
- Centralized Kubernetes observability
- Node, namespace, pod and container monitoring
- CPU, memory and network utilization dashboards

## Architecture

AWS EKS → Prometheus → AWS Load Balancer → Grafana Cloud

## Repository Structure

| File | Description |
|------|-------------|
| main.tf | AWS EKS infrastructure |
| iam.tf | IAM roles and permissions |
| helm.tf | Helm chart deployments |
| variable.tf | Terraform input variables |

## Deployment

Review the Terraform variables and AWS configuration before deployment.

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

## Monitoring Dashboards

Grafana dashboards provide visibility into:

- Kubernetes cluster health
- Node resource utilization
- Namespace resource consumption
- Pod and container performance
- CPU and memory utilization
- Network bandwidth

## Future Enhancements

- Grafana alerting
- Prometheus persistent storage
- Secure private connectivity
- Centralized logging with Loki
- Distributed tracing with Tempo

## Security Note

This implementation is intended for learning and demonstration. Secure the Prometheus endpoint before production use.

## Author

Kiran Panchavati

DevSecOps | Kubernetes | Cloud Security | Automation
