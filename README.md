# DevOps CI/CD Project: OpenWebUI on Azure Kubernetes

##  Quick Setup

### Prerequisites
1. Azure Account
2. Terraform installed
3. kubectl installed
4. Docker Desktop
5. Git

### Environment Variables Setup

1. Copy the environment template:
\\\ash
cp .env.example .env
\\\

2. Edit \.env\ and add your actual values:
\\\ash
AZURE_SUBSCRIPTION_ID=your-actual-subscription-id
GROQ_API_KEY=your-actual-groq-api-key
\\\

3. Load environment variables (PowerShell):
\\\powershell
Get-Content .env | ForEach-Object {
    if ($_ -match '^([^=]+)=(.*)$') {
        [Environment]::SetEnvironmentVariable($Matches[1], $Matches[2], 'Process')
    }
}
\\\

### Deployment

#### 1. Deploy Infrastructure
\\\powershell
cd terraform-aks
terraform init
terraform apply
\\\

#### 2. Configure kubectl
\\\powershell
az aks get-credentials --resource-group openwebui-aks-rg --name openwebui-aks
\\\

#### 3. Update Kubernetes Secret
\\\powershell
kubectl create secret generic groq-api-key \
  --from-literal=api-key=$env:GROQ_API_KEY \
  -n openwebui
\\\

#### 4. Deploy Application
\\\powershell
cd kubernetes
kubectl apply -f openwebui-fixed.yaml
\\\

#### 5. Access Application
\\\powershell
kubectl port-forward -n openwebui svc/openwebui-svc 8081:8080
\\\

Open: http://localhost:8081

##  Security Notes

- **Never commit \.env\ file**
- **Never commit actual API keys**
- Use environment variables or secret management tools
- Rotate keys regularly

##  Documentation

Full documentation in [PROJECT_DOCUMENTATION.md](PROJECT_DOCUMENTATION.md)

##  Author

**Aravind**
- GitHub: [@ARAVINDAN20](https://github.com/ARAVINDAN20)
- Email: aravindanm@karunya.edu.in
