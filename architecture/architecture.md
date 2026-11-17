
```mermaid
flowchart TD
    Dev["Developer"] --> GitHub["GitHub Repository"]
    GitHub --> CI["GitHub Actions CI"]
    CI --> Tests["Linting and Unit Tests"]
    Tests --> Build["Docker Build"]
    Build --> Trivy{"Trivy Security Gate"}
    Trivy -->|Pass| Deploy["GitHub Actions Deployment"]
    Trivy -->|Fail| Block["Deployment Blocked"]

    Deploy --> OIDC["AWS IAM OIDC Role"]
    OIDC --> ECR["Amazon ECR"]

    subgraph AWS["AWS Cloud - Proposed Infrastructure"]
        subgraph VPC["VPC"]
            ALB["Application Load Balancer - Public Subnets"]
            ECS["ECS Fargate - Private Subnet"]
            ALB --> ECS
        end
        ECR --> ECS
        ECS --> Logs["CloudWatch Logs"]
        ECS --> Alarm["CloudWatch CPU Alarm"]
    end

    Users["Application Users"] --> ALB

    Terraform["Terraform IaC"] --> VPC
    Terraform --> State["S3 Remote State"]
    State --> Lock["DynamoDB State Locking"]
```
