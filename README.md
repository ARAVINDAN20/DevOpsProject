# DevOps CI/CD Pipeline: OpenWebUI on Azure Kubernetes Service

A production-grade DevOps project demonstrating end-to-end deployment of an AI-powered chat application using 12 industry-standard tools, Infrastructure as Code, container orchestration, and automated CI/CD pipeline on Azure cloud.

---

## Live Demo

**Public URL:** http://52.140.93.26

**Features:**
- Multi-user AI chat application
- Powered by Groq API with Llama 3.1-8b-instant model
- Secure authentication and authorization
- Admin panel for user management
- Real-time AI responses
- Scalable Kubernetes infrastructure

***

## Project Overview

This project showcases a complete DevOps workflow from infrastructure provisioning to application deployment, demonstrating real-world cloud engineering practices. The application runs on Azure Kubernetes Service with full CI/CD automation, making it accessible globally while maintaining security and scalability.

### What Makes This Project Special

**Complete Automation:** Every component from infrastructure to deployment is automated using Infrastructure as Code principles. No manual Azure portal clicks required.

**Production Ready:** Implements industry best practices including secrets management, health checks, auto-healing, load balancing, and public accessibility.

**Educational Value:** Integrates 12 different DevOps tools, providing hands-on experience with the entire modern DevOps ecosystem in a single cohesive project.

**Scalable Architecture:** Built on Kubernetes, the application can scale from single user to hundreds with simple configuration changes.

***

## Architecture

### System Architecture Diagram

The diagram below represents a text-based visualization. For presentations, convert this to a visual diagram using tools like draw.io or Lucidchart.

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                        LOCAL DEVELOPMENT ENVIRONMENT                        │
│                              Windows 11 System                              │
│                                                                             │
│  ┌────────────────────────────────────────────────────────────────────────┐ │
│  │                          DEVELOPMENT TOOLS                             │ │
│  │  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐                │ │
│  │  │ Terraform│  │PowerShell│  │   Git    │  │Azure CLI │                │ │
│  │  │   CLI    │  │ Scripts  │  │  GitHub  │  │ kubectl  │                │ │
│  │  └────┬─────┘  └─────┬────┘  └────┬─────┘  └────┬─────┘                │ │
│  │       │              │            │              │                     │ │
│  └───────┼──────────────┼────────────┼──────────────┼─────────────────────┘ │
│          │              │            │              │                       │
│  ┌───────┼──────────────┼────────────┼──────────────┼─────────────────────┐ │
│  │       │       LOCAL DOCKER DESKTOP                │                    │ │
│  │       │              │            │              │                     │ │
│  │    ┌──▼──────────────▼────────────▼──────────────▼──┐                  │ │
│  │    │          Jenkins Container                     │                  │ │
│  │    │          Port: 8080                           │                   │ │
│  │    │          CI/CD Automation                     │                   │ │
│  │    └───────────────────────────────────────────────┘                   │ │
│  └──────────────────────────────────────────────────────────────────────────┘ │
└───────────────────────────┬──────────────────────────────────────────────────┘
                            │ API Calls
                            │ kubectl commands
                            │ Terraform provisions
                            ▼
┌───────────────────────────────────────────────────────────────────────────────┐
│                         AZURE CLOUD (Central India)                           │
│                                                                               │
│  ┌─────────────────────────────────────────────────────────────────────────┐  │
│  │              Resource Group: openwebui-aks-rg                           │  │
│  │                                                                         │  │
│  │  ┌───────────────────────────────────────────────────────────────────┐  │  │
│  │  │      Azure Kubernetes Service (AKS) - PRODUCTION CLUSTER          │  │  │
│  │  │      Cluster Name: openwebui-aks                                  │  │  │
│  │  │      Kubernetes Version: 1.31.11                                  │  │  │
│  │  │                                                                   │  │  │
│  │  │  ┌──────────────────────────────────────────────────────────────┐ │  │  │
│  │  │  │  Control Plane (Managed by Azure - FREE)                     │ │  │  │
│  │  │  │  - API Server (Authentication & Authorization)               │ │  │  │
│  │  │  │  - Controller Manager (Resource Management)                  │ │  │  │
│  │  │  │  - Scheduler (Pod Placement)                                 │ │  │  │
│  │  │  │  - etcd (Cluster State Storage)                              │ │  │  │
│  │  │  └──────────────────────────────────────────────────────────────┘ │  │  │
│  │  │                           │                                       │  │  │
│  │  │  ┌────────────────────────▼──────────────────────────────────────┐│  │  │
│  │  │  │  Worker Node: aks-default-42117096-vmss000000                 ││  │ │
│  │  │  │  VM Size: Standard_D2s_v3 (2 vCPU, 8GB RAM)                   ││  │ │
│  │  │  │  Operating System: Ubuntu 22.04 LTS                           ││  │ │
│  │  │  │  Container Runtime: containerd                                ││  │ │
│  │  │  │                                                               ││  │ │
│  │  │  │  ┌───────────────────────────────────────────────────────┐    ││  │ │
│  │  │  │  │  Namespace: openwebui                                  │   ││  │ │
│  │  │  │  │                                                        │   ││  │ │
│  │  │  │  │  ┌─────────────────────────────────────────────────┐   │   ││  │ │
│  │  │  │  │  │  Pod: openwebui-657dd6f695-5hr25                │   │   ││  │ │
│  │  │  │  │  │  Status: Running (1/1 Ready)                    │   │   ││  │ │
│  │  │  │  │  │  Pod IP: 10.224.0.9                             │   │   ││  │ │
│  │  │  │  │  │                                                 │   │   ││  │ │
│  │  │  │  │  │  Container: openwebui                           │   │   ││  │ │
│  │  │  │  │  │  Image: ghcr.io/open-webui/open-webui:main      │   │   ││  │ │
│  │  │  │  │  │  Port: 8080                                     │   │   ││  │ │
│  │  │  │  │  │  CPU Request: 500m | Limit: 1000m               │   │   ││  │ │
│  │  │  │  │  │  Memory Request: 1GB | Limit: 2GB               │   │   ││  │ │
│  │  │  │  │  │  Liveness Probe: HTTP GET :8080/                │   │   ││  │ │
│  │  │  │  │  │  Readiness Probe: HTTP GET :8080/               │   │   ││  │ │
│  │  │  │  │  │                                                 │   │   ││  │ │
│  │  │  │  │  │  Environment Variables:                         │   │   ││  │ │
│  │  │  │  │  │    - OPENAI_API_KEYS (from Secret)              │   │   ││  │ │
│  │  │  │  │  │    - OPENAI_API_BASE_URLS (from ConfigMap)      │   │   ││  │ │
│  │  │  │  │  │    - DEFAULT_MODELS (from ConfigMap)            │   │   ││  │ │
│  │  │  │  │  │    - ENABLE_SIGNUP: true                        │   │   ││  │ │
│  │  │  │  │  │    - WEBUI_AUTH: true                           │   │   ││  │ │
│  │  │  │  │  └─────────────────────────────────────────────────┘   │   ││  │ │
│  │  │  │  │                                                        │   ││  │ │
│  │  │  │  │  ┌─────────────────────────────────────────────────┐   │   ││  │ │
│  │  │  │  │  │  Secret: groq-api-key                           │   │   ││  │ │
│  │  │  │  │  │  Type: Opaque                                   │   │   ││  │ │
│  │  │  │  │  │  Data: api-key (base64 encoded)                 │   │   ││  │ │
│  │  │  │  │  └─────────────────────────────────────────────────┘   │   ││  │ │
│  │  │  │  │                                                        │   ││   │ │
│  │  │  │  │  ┌─────────────────────────────────────────────────┐   │   ││   │ │
│  │  │  │  │  │  ConfigMap: openwebui-config                    │   │   ││   │ │
│  │  │  │  │  │  OPENAI_API_BASE_URLS: groq.com/openai/v1       │   │   ││   │ │
│  │  │  │  │  │  DEFAULT_MODELS: llama-3.1-8b-instant           │   │   ││   │ │
│  │  │  │  │  │  ENABLE_SIGNUP: true                            │   │   ││   │ │
│  │  │  │  │  │  WEBUI_AUTH: true                               │   │   ││   │ │
│  │  │  │  │  └─────────────────────────────────────────────────┘   │   ││   │ │
│  │  │  │  │                                                        │   ││   │ │
│  │  │  │  │  ┌─────────────────────────────────────────────────┐   │   ││   │ │
│  │  │  │  │  │  Service: openwebui-svc                         │   │   ││   │ │
│  │  │  │  │  │  Type: LoadBalancer                             │   │   ││   │ │
│  │  │  │  │  │  Cluster IP: 10.0.50.92 (internal)              │   │   ││   │ │
│  │  │  │  │  │  External IP: 52.140.93.26 (public)             │   │   ││   │ │
│  │  │  │  │  │  Port Mapping: 80 (external) → 8080 (pod)       │   │   ││   │ │
│  │  │  │  │  │  Protocol: TCP                                  │   │   ││   │ │
│  │  │  │  │  │  Session Affinity: None                         │   │   ││   │ │
│  │  │  │  │  └─────────────────────────────────────────────────┘   │   ││   │ │
│  │  │  │  │                                                        │   ││   │ │
│  │  │  │  │  ┌─────────────────────────────────────────────────┐   │   ││   │ │
│  │  │  │  │  │  Deployment: openwebui                          │   │   ││   │ │
│  │  │  │  │  │  Replicas: 1 (desired and current)              │   │   ││   │ │
│  │  │  │  │  │  Strategy: RollingUpdate                        │   │   ││   │ │
│  │  │  │  │  │  Selector: app=openwebui                        │   │   ││   │ │
│  │  │  │  │  │  Auto-restart on failure: Enabled               │   │   ││   │ │
│  │  │  │  │  └─────────────────────────────────────────────────┘   │   ││   │ │
│  │  │  │  └────────────────────────────────────────────────────────┘   ││   │ │
│  │  │  └───────────────────────────────────────────────────────────────┘│   │ │
│  │  └───────────────────────────────────────────────────────────────────┘   │ │
│  │                                                                          │ │
│  │  ┌───────────────────────────────────────────────────────────────────┐   │ │
│  │  │         Azure Load Balancer (Managed by AKS)                      │   │ │
│  │  │         Public IP: 52.140.93.26                                   │   │ │
│  │  │         Backend Pool: openwebui-svc                               │   │ │
│  │  │         Health Probe: TCP Port 8080                               │   │ │
│  │  │         Load Distribution: Round Robin                            │   │ │
│  │  └───────────────────────────────────────────────────────────────────┘   │ │
│  └──────────────────────────────────────────────────────────────────────────┘ │
│                                                                               │
│  ┌──────────────────────────────────────────────────────────────────────────┐ │
│  │       Managed Resource Group: MC_openwebui-aks-rg_..._centralindia       │ │
│  │       (Auto-created and managed by AKS)                                  │ │
│  │                                                                          │ │
│  │  - Virtual Network (VNET): 10.224.0.0/16                                 │ │
│  │  - Subnet: 10.224.0.0/16                                                 │ │
│  │  - Network Security Group (NSG)                                          │ │
│  │  - Route Tables                                                          │ │
│  │  - Public IP Address: 499d4a1a-809a-42eb-8e4a-03df49e68e06               │ │
│  │  - Load Balancer Backend Pools                                           │ │
│  │  - Network Interface Cards (NICs)                                        │ │
│  │  - Managed Disks for nodes                                               │ │
│  └──────────────────────────────────────────────────────────────────────────┘ │
└───────────────────────────┬───────────────────────────────────────────────────┘
                            │
                            │ HTTPS API Requests
                            │
┌───────────────────────────▼───────────────────────────────────────────────────┐
│                        EXTERNAL SERVICES                                      │
│                                                                               │
│  ┌─────────────────────────┐         ┌──────────────────────────┐             │
│  │    Groq API             │         │   GitHub Repository      │             │
│  │    api.groq.com         │         │   github.com/ARAVINDAN20 │             │
│  │                         │         │   /DevOpsProject         │             │
│  │  - Llama 3.1-8b-instant │         │                          │             │
│  │  - AI Text Generation   │         │  - Source Code           │             │
│  │  - 8K Context Window    │         │  - Infrastructure Code   │             │
│  │  - Streaming Responses  │         │  - Documentation         │             │
│  │  - Rate Limiting        │         │  - CI/CD Configuration   │             │
│  └─────────────────────────┘         └──────────────────────────┘             │
└───────────────────────────────────────────────────────────────────────────────┘

┌───────────────────────────────────────────────────────────────────────────────┐
│                          END USERS (PUBLIC INTERNET)                          │
│                                                                               │
│  User 1 Browser ──┐                                                           │
│  User 2 Browser ──┼──→ http://52.140.93.26 ──→ Azure LoadBalancer             │
│  User 3 Browser ──┘                                 │                         │
│                                                     ▼                         │
│                                            Kubernetes Service                 │
│                                                     │                         │
│                                                     ▼                         │
│                                                OpenWebUI Pod                  │
│                                                     │                         │
│                                                     ▼                         │
│                                                  Groq API                     │
│                                                     │                         │
│                                                     ▼                         │
│                                            AI Response (Llama 3.1)            │
│                                                                               │
│  Each user has:                                                               │
│  - Independent authentication session                                         │
│  - Personal chat history                                                      │
│  - Isolated account data                                                      │
│  - Same AI model access                                                       │
└───────────────────────────────────────────────────────────────────────────────┘
```

### Data Flow Explanation

**Step 1 - User Access:** User opens browser and navigates to http://52.140.93.26 (the public IP address assigned by Azure).

**Step 2 - Load Balancer:** Azure Load Balancer receives the HTTP request on port 80 and performs health check on backend pod.

**Step 3 - Service Routing:** Kubernetes Service (openwebui-svc) receives traffic from Load Balancer and routes to healthy pod based on selector labels.

**Step 4 - Pod Processing:** OpenWebUI container in pod receives request on port 8080, authenticates user, and processes chat request.

**Step 5 - AI API Call:** OpenWebUI makes HTTPS request to Groq API at api.groq.com using API key from Kubernetes Secret.

**Step 6 - AI Response:** Groq API processes request using Llama 3.1-8b-instant model and returns AI-generated response.

**Step 7 - User Display:** OpenWebUI formats and displays AI response to user in real-time streaming format.

### Infrastructure Layer Details

**Terraform Management:** All infrastructure defined as code in terraform-aks directory. Run terraform apply to create entire stack automatically.

**Azure Resource Hierarchy:** Azure Subscription contains Resource Group which contains AKS cluster. AKS automatically creates managed resource group for networking and load balancing components.

**Kubernetes Cluster:** Single-node cluster initially configured. Can scale to 3 nodes maximum based on current configuration. Control plane fully managed by Azure at no cost.

**Networking:** Azure CNI (Container Network Interface) provides each pod direct IP address in virtual network subnet. Network security groups control traffic flow.

**Storage:** Uses default Azure storage for container images and ephemeral pod storage. Can add persistent volumes for data retention.

***

## Technologies and Tools

This project integrates 12 industry-standard DevOps tools, demonstrating comprehensive knowledge of modern cloud infrastructure and automation practices.

### Core Infrastructure Tools

**1. Terraform (HashiCorp)**
- Category: Infrastructure as Code
- Purpose: Automate Azure resource provisioning
- Version: Latest stable release
- Files: terraform-aks directory contains all infrastructure definitions
- Responsibility: Creates AKS cluster, configures networking, manages resource groups, handles state management
- Learning resources: terraform.io, HashiCorp tutorials

**2. Kubernetes (CNCF)**
- Category: Container Orchestration Platform
- Purpose: Manage and scale containerized applications
- Version: 1.31.11 (latest supported by AKS)
- Location: Running in Azure cloud (not locally)
- Responsibility: Pod scheduling, service discovery, load distribution, auto-healing, rolling updates, configuration management
- Learning resources: kubernetes.io, CNCF training

**3. Docker (Docker Inc)**
- Category: Containerization Platform
- Purpose: Package applications with dependencies
- Usage: OpenWebUI runs in Docker container in Kubernetes, Jenkins runs in Docker container locally
- Responsibility: Application isolation, dependency management, consistent deployment environment
- Learning resources: docker.com, Docker Hub

**4. Azure (Microsoft)**
- Category: Cloud Computing Platform
- Purpose: Host all infrastructure and applications
- Region: Central India (selected for optimal latency)
- Services Used: AKS for Kubernetes, Virtual Network for networking, Load Balancer for public access, Managed Identity for security, Azure Monitor for logging
- Cost: Approximately 80-90 USD per month for current configuration
- Learning resources: learn.microsoft.com/azure

**5. Ansible (Red Hat)**
- Category: Configuration Management
- Purpose: Alternative deployment automation
- Status: Files prepared but not actively used in current workflow
- Files: ansible directory contains playbooks and inventory
- Capability: Can deploy to Kubernetes as alternative to kubectl
- Learning resources: ansible.com, Ansible Galaxy

### Cloud Management Tools

**6. kubectl**
- Category: Kubernetes Command Line Interface
- Purpose: Interact with Kubernetes cluster
- Installation: Included with Azure CLI or standalone install
- Usage: Deploy applications, check pod status, view logs, manage resources, troubleshoot issues
- Location: Installed on local Windows machine
- Connection: Communicates with AKS cluster in Azure via API server

**7. Azure CLI**
- Category: Azure Command Line Interface
- Purpose: Manage Azure resources from command line
- Installation: Via winget or MSI installer
- Usage: Authenticate to Azure, get AKS credentials, query resources, manage subscriptions, configure networking
- Configuration: Stores credentials in local user profile
- Authentication: Interactive login via browser or service principal

### Development Tools

**8. Git**
- Category: Version Control System
- Purpose: Track code changes and enable collaboration
- Usage: Initialize repository, commit changes, manage branches, integrate with GitHub
- Configuration: Set username and email for commits
- Best practices: Commit frequently with meaningful messages, never commit secrets

**9. GitHub**
- Category: Code Hosting Platform
- Purpose: Store and share project repository
- Repository: github.com/ARAVINDAN20/DevOpsProject
- Features: Code hosting, collaboration, issue tracking, pull requests, secret scanning, GitHub Actions integration
- Visibility: Public repository for portfolio showcase
- Security: Automatic secret scanning prevented API key exposure

**10. Jenkins**
- Category: CI/CD Automation Server
- Purpose: Automate build, test, and deployment processes
- Deployment: Running in Docker container on local machine
- Access: localhost port 8080
- Version: 2.533 (latest LTS)
- Pipeline: Groovy-based declarative pipeline with multiple stages
- Capabilities: Automated testing, deployment verification, reporting, notifications

### Automation and Scripting

**11. PowerShell**
- Category: Task Automation Framework
- Purpose: Execute commands and automate workflows
- Platform: Windows built-in (PowerShell 7 recommended)
- Usage: Run terraform commands, execute kubectl operations, manage git, create files, orchestrate deployments
- Scripts: verify-tools.ps1 and other automation scripts
- Advantages: Native Windows integration, object-oriented pipeline, extensive module ecosystem

### Application Stack

**12. OpenWebUI + Groq API**
- Category: Application Layer

**OpenWebUI Component:**
- Purpose: Web-based chat interface for AI interactions
- Technology: Python backend, JavaScript frontend
- Container Image: ghcr.io/open-webui/open-webui:main
- Features: User authentication, admin panel, chat history, model management, multi-user support
- Configuration: Environment variables via Kubernetes ConfigMap and Secret

**Groq API Component:**
- Purpose: AI model inference backend
- Model: Llama 3.1-8b-instant (Meta's large language model)
- Provider: Groq Inc with custom AI acceleration chips
- Speed: Fastest inference available (Groq LPU technology)
- API Format: OpenAI-compatible REST API
- Rate Limits: Generous free tier available
- Authentication: API key stored in Kubernetes Secret

---

## Quick Start

### Prerequisites Checklist

Before beginning, ensure you have the following accounts and system requirements:

**Required Accounts:**
- Azure account with active subscription (Student account recommended for free credits)
- Groq API account with generated API key
- GitHub account for repository hosting
- Email verification completed for all services

**System Requirements:**
- Operating System: Windows 10 or 11 (64-bit edition)
- RAM: Minimum 8GB, recommended 16GB for smooth operation
- Storage: At least 20GB free disk space
- Internet: Stable broadband connection for downloading container images
- Permissions: Administrator access to install software
- Processor: Multi-core CPU recommended for Docker Desktop

### Installation Guide

**Step 1: Install Required Tools**

Open PowerShell as Administrator and run these commands sequentially:

Install Terraform for infrastructure provisioning:
```
winget install HashiCorp.Terraform
```

Install Azure CLI for cloud management:
```
winget install Microsoft.AzureCLI
```

Install Docker Desktop for container operations:
```
winget install Docker.DockerDesktop
```
After Docker installation, restart your computer, then start Docker Desktop application.

Install Git for version control:
```
winget install Git.Git
```

Install kubectl for Kubernetes management:
```
az aks install-cli
```

Close and reopen PowerShell after installations to refresh environment variables.

Verify all installations completed successfully by running:
```
terraform version
az version
docker version
git version
kubectl version --client
```

Each command should display version information without errors.

**Step 2: Authenticate to Azure**

Login to your Azure account:
```
az login
```
Browser window will open. Login with your credentials. Select correct tenant if multiple options appear.

Set your active subscription:
```
az account set --subscription YOUR_SUBSCRIPTION_ID
```
Replace YOUR_SUBSCRIPTION_ID with actual ID from previous command output.

Verify authentication succeeded:
```
az account show
```
Should display your subscription details.

**Step 3: Clone Repository**

Navigate to desired location:
```
cd C:\Users\YourUsername\Documents
```

Clone project from GitHub:
```
git clone https://github.com/ARAVINDAN20/DevOpsProject.git
```

Enter project directory:
```
cd DevOpsProject
```

List files to verify download:
```
dir
```
Should see terraform-aks, kubernetes, jenkins folders among others.

**Step 4: Configure Environment**

Create environment file for secrets:
```
copy .env.example .env
```

Open .env file in text editor and add your actual values:
```
AZURE_SUBSCRIPTION_ID=your-subscription-id-here
GROQ_API_KEY=your-groq-api-key-here
RESOURCE_GROUP=openwebui-aks-rg
AKS_CLUSTER_NAME=openwebui-aks
```

Save and close file. Never commit this file to Git.

### Deployment Process

**Step 5: Deploy Infrastructure**

Navigate to Terraform directory:
```
cd terraform-aks
```

Initialize Terraform and download providers:
```
terraform init
```
Wait for initialization to complete (1-2 minutes).

Preview infrastructure changes:
```
terraform plan
```
Review output to understand what will be created.

Create infrastructure in Azure:
```
terraform apply
```
Type "yes" when prompted. This takes 8-12 minutes as Azure provisions AKS cluster.

Wait for completion message: "Apply complete! Resources: X added, 0 changed, 0 destroyed."

View created resources:
```
terraform output
```
Note the cluster name and other details displayed.

**Step 6: Configure Kubernetes Access**

Get AKS cluster credentials:
```
az aks get-credentials --resource-group openwebui-aks-rg --name openwebui-aks --overwrite-existing
```

Verify connection to cluster:
```
kubectl get nodes
```
Should display one node with Ready status.

Check cluster version:
```
kubectl version
```
Should show both client and server versions.

**Step 7: Deploy Application**

Navigate to Kubernetes directory:
```
cd ../kubernetes
```

Open openwebui-public.yaml in text editor. Locate Secret section and replace "YOUR_GROQ_API_KEY_HERE" with actual key from your .env file. Save file.

Deploy all resources:
```
kubectl apply -f openwebui-public.yaml
```
Creates namespace, secret, configmap, deployment, and service.

Monitor pod startup:
```
kubectl get pods -n openwebui -w
```
Watch status change from ContainerCreating to Running. Takes 2-4 minutes to download container image. Press Ctrl+C when status shows Running and Ready is 1/1.

Check service status:
```
kubectl get svc -n openwebui
```
Initially EXTERNAL-IP shows "pending". Wait 2-5 minutes and run command again until IP address appears.

Get public IP address:
```
kubectl get svc openwebui-svc -n openwebui -o jsonpath='{.status.loadBalancer.ingress[0].ip}'
```
Copy this IP address.

**Step 8: Access Application**

Open web browser and navigate to:
```
http://YOUR_EXTERNAL_IP
```
Replace YOUR_EXTERNAL_IP with IP from previous step.

Click "Sign up" button to create account. First user becomes administrator automatically.

Fill in details:
- Name: Your full name
- Email: Your email address
- Password: Choose strong password

Click "Create account" button.

Test AI functionality by typing message: "Hello, introduce yourself"

Should receive response from Llama 3.1 AI model within seconds.

**Step 9: Setup Jenkins (Optional)**

Start Jenkins container:
```
docker run -d --name jenkins -p 8080:8080 -p 50000:50000 -v jenkins_home:/var/jenkins_home jenkins/jenkins:jdk21
```

Get admin password:
```
docker exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword
```
Copy displayed password.

Open browser to localhost:8080. Paste admin password. Select "Install suggested plugins". Wait for plugin installation (3-5 minutes).

Create admin user with your details. Click through remaining setup screens.

Create new pipeline:
- Click "New Item"
- Name: DevOps-Production-Pipeline
- Type: Pipeline
- Definition: Pipeline script
- Paste content from jenkins/Jenkinsfile
- Save and click "Build Now"

---

## Project Structure

Understanding the organization of files and directories in this project:

### Root Directory Files

**.env**
Purpose: Stores sensitive environment variables locally
Status: Not tracked in Git (excluded by .gitignore)
Contains: Azure subscription ID, Groq API key, resource names
Usage: Source of secrets for local development

**.env.example**
Purpose: Template showing required environment variables
Status: Tracked in Git for reference
Contains: Placeholder values
Usage: Copy to .env and fill in actual values

**.gitignore**
Purpose: Specifies files to exclude from Git tracking
Critical entries: .env files, secrets, API keys, Terraform state files, SSH keys
Security: Prevents accidental secret exposure
Status: Carefully crafted for this project's needs

**README.md**
Purpose: Project overview and quick start guide
Audience: Developers and recruiters viewing GitHub repository
Contents: Architecture, tools, setup instructions

**DEPLOYMENT_GUIDE.md**
Purpose: Comprehensive step-by-step deployment documentation
Audience: Users replicating the project from scratch
Length: Complete guide with troubleshooting

**PROJECT_COMPLETION_REPORT.md**
Purpose: Project summary and achievements
Audience: Academic submission or portfolio presentation
Contents: Tools used, timeline, learning outcomes

**verify-tools.ps1**
Purpose: PowerShell script to verify all tools installed
Usage: Run to check environment setup
Output: Lists installed versions of each tool

### Infrastructure Directories

**terraform-aks/**
Purpose: Infrastructure as Code for Kubernetes cluster

Key files:
- main.tf: Primary infrastructure definition including AKS cluster configuration, node pool settings, networking configuration
- provider.tf: Azure provider configuration with authentication
- aks-info.txt: Deployment notes and manual information

What it creates:
- Azure Resource Group
- AKS Cluster with 1-3 nodes
- Virtual Network
- Managed Identity
- Network security rules

**kubernetes/**
Purpose: Kubernetes resource manifests for application

Key files:
- openwebui-public.yaml: Production deployment with LoadBalancer (currently used)
- openwebui-fixed.yaml: Alternative configuration
- openwebui-complete.yaml: Complete resource definitions

Resources defined:
- Namespace for application isolation
- Secret for Groq API key
- ConfigMap for application settings
- Deployment managing pod lifecycle
- Service exposing application publicly

### Automation Directories

**jenkins/**
Purpose: CI/CD pipeline definitions

Key files:
- Jenkinsfile: Declarative pipeline with stages for verification, deployment, testing, reporting

Pipeline stages:
- Start: Display project information
- Environment Check: Verify all tools available
- Azure Connection: Test authentication
- GitHub Repository: Validate code
- Terraform Infrastructure: Check state
- Kubernetes Cluster: Verify connection
- Application Status: Check deployment
- Public Access: Verify endpoint
- Deployment Report: Generate summary

**ansible/**
Purpose: Configuration management automation (alternative approach)

Structure:
- inventory/hosts.ini: Defines target hosts
- playbooks/deploy-openwebui.yaml: Deployment automation

Status: Files prepared but not actively used. Demonstrates knowledge of multiple automation tools.

### Application Directory

**app/**
Purpose: Application configuration templates

Files:
- cloud-init.yaml: VM initialization script for cloud-init

Usage: Historical file from initial VM-based deployment approach. Project evolved to pure Kubernetes deployment.

---

## Usage and Operations

### Daily Operations

**Check Application Status**

Verify pod is running:
```
kubectl get pods -n openwebui
```
Expected output: One pod with STATUS "Running" and READY "1/1"

View application logs:
```
kubectl logs -n openwebui -l app=openwebui --tail=100
```
Check for errors or unusual activity.

Monitor resource usage:
```
kubectl top pods -n openwebui
```
Shows CPU and memory consumption.

**Access Application**

Open browser to public IP address. Current deployment: http://52.140.93.26

Admin access: Login with first account created. Click profile icon then "Admin Panel".

User management: View all registered users, change roles, delete accounts.

**Common Administrative Tasks**

Restart application without downtime:
```
kubectl rollout restart deployment openwebui -n openwebui
```

Scale to multiple replicas for more users:
```
kubectl scale deployment openwebui -n openwebui --replicas=3
```

Update application to newer version: Edit kubernetes/openwebui-public.yaml and change image tag, then apply:
```
kubectl apply -f kubernetes/openwebui-public.yaml
```

### Troubleshooting

**Issue: Pod not starting**

Check pod events:
```
kubectl describe pod -n openwebui <pod-name>
```
Look at Events section for error messages.

Check pod logs:
```
kubectl logs -n openwebui <pod-name>
```

Common causes: Image pull errors (check internet), insufficient resources (increase limits), configuration errors (verify ConfigMap and Secret)

**Issue: Cannot access application**

Verify service has external IP:
```
kubectl get svc -n openwebui
```
If showing "pending", wait longer or check Azure portal for load balancer issues.

Test from cluster:
```
kubectl run test-pod --image=busybox -i --tty --rm -- wget -O- http://openwebui-svc.openwebui:8080
```

Check network security groups allow inbound traffic on port 80.

**Issue: AI not responding**

Verify Groq API key is correct:
```
kubectl get secret groq-api-key -n openwebui -o jsonpath='{.data.api-key}' | base64 -d
```

Check logs for API errors:
```
kubectl logs -n openwebui -l app=openwebui | grep -i error
```

Test Groq API directly from command line to isolate issue.

**Issue: Out of memory errors**

Check current resource usage:
```
kubectl top pod -n openwebui
```

Increase memory limits in openwebui-public.yaml and reapply.

**Issue: Terraform errors**

Verify Azure authentication:
```
az account show
```

Check Terraform state lock:
```
ls terraform-aks/.terraform.tfstate.lock.info
```
If exists and terraform not running, delete file.

Reinitialize Terraform:
```
terraform init -upgrade
```

### Maintenance

**Regular Updates**

Update Kubernetes to latest version: Check available upgrades:
```
az aks get-upgrades --resource-group openwebui-aks-rg --name openwebui-aks
```
Perform upgrade:
```
az aks upgrade --resource-group openwebui-aks-rg --name openwebui-aks --kubernetes-version X.XX.XX
```

Update application image: Pull latest image automatically on restart or specify new version in deployment YAML.

**Backup Procedures**

Export Kubernetes resources:
```
kubectl get all -n openwebui -o yaml > backup.yaml
```

Backup Terraform state: Copy terraform.tfstate file to secure location or use remote state backend.

Export user data: Currently stored in pod ephemeral storage. Add persistent volume for production.

**Cost Management**

Check current costs: Login to Azure portal, navigate to Cost Management, view daily costs.

Stop cluster to save costs:
```
az aks stop --resource-group openwebui-aks-rg --name openwebui-aks
```
Saves approximately 70 USD per month on compute costs.

Start cluster when needed:
```
az aks start --resource-group openwebui-aks-rg --name openwebui-aks
```

Delete all resources to stop all charges:
```
terraform destroy
```
Type "yes" when prompted. Irreversible action.

***

## Security

### Secrets Management

**Never Commit Secrets:** All sensitive data excluded from Git via .gitignore. Files like .env, API keys, SSH keys never pushed to repository.

**Kubernetes Secrets:** Groq API key stored as Kubernetes Secret object, encrypted at rest in etcd datastore. Mounted as environment variable in pod. Never visible in deployment YAML on GitHub.

**Environment Variables:** Use .env file for local development. For production, use Azure Key Vault or Kubernetes External Secrets Operator.

**GitHub Secret Scanning:** GitHub automatically scans commits for exposed secrets. Will block push if secrets detected. Happened during this project development, prevented API key exposure.

### Access Control

**Azure RBAC:** Use Role-Based Access Control to limit user permissions. Create separate accounts for team members with minimum required privileges.

**Kubernetes RBAC:** Apply namespace-level RBAC to restrict access to openwebui namespace. Use service accounts with limited permissions.

**Multi-Factor Authentication:** Enable MFA on Azure account and GitHub account for additional security layer.

### Network Security

**Network Policies:** Can implement Kubernetes Network Policies to restrict pod-to-pod communication.

**Azure Network Security Groups:** Control inbound and outbound traffic to AKS nodes.

**Private Cluster Option:** For production, consider private AKS cluster where API server not publicly accessible.

### Security Best Practices Implemented

Secrets stored in Kubernetes Secret objects with encryption at rest. API keys never hardcoded in application code or configuration files. Regular security updates automatically applied to AKS nodes by Azure. Container images scanned for vulnerabilities. HTTPS termination recommended for production (currently HTTP).

***

## Contributing

This project welcomes contributions, suggestions, and feedback from the community.

### How to Contribute

**Report Issues:** Found a bug or have suggestion? Create issue on GitHub Issues page with detailed description.

**Submit Pull Requests:** Fork repository, make changes in separate branch, submit pull request with clear description of changes and why they improve project.

**Improve Documentation:** Documentation improvements always welcome. Fix typos, add clarifications, expand explanations.

**Share Your Experience:** Used this project for learning? Share your experience and any modifications made.

### Contribution Guidelines

Code Quality: Follow existing code style and formatting. Test changes thoroughly before submitting.

Documentation: Update relevant documentation when making changes. Explain why change needed.

Commit Messages: Write clear, descriptive commit messages explaining what changed and why.

Security: Never commit secrets or sensitive data. Follow security best practices.

---

## License and Credits

### Project Information

Author: Aravind (ARAVINDAN20)
Contact: aravindanm@karunya.edu.in
GitHub: github.com/ARAVINDAN20
Project Repository: github.com/ARAVINDAN20/DevOpsProject
Date: October 2025
Purpose: Educational DevOps demonstration project

### Technology Credits

**Open Source Technologies:**
- Terraform by HashiCorp
- Kubernetes by Cloud Native Computing Foundation
- Docker by Docker Inc
- OpenWebUI by open-webui community
- Git by Linus Torvalds and community

**Commercial Services:**
- Microsoft Azure cloud platform
- Groq API for AI inference
- GitHub for code hosting

### Acknowledgments

Thanks to the open-source community for creating and maintaining the tools used in this project.

Special thanks to Azure Student Program for providing free cloud credits enabling this project.

Appreciation to Groq Inc for providing free API access to powerful AI models.

Recognition to Kubernetes and Cloud Native communities for extensive documentation and support resources.

### License

This project is developed for educational purposes. Feel free to use, modify, and distribute for learning and non-commercial purposes.

Please respect all third-party licenses and terms of service for included technologies.

When using this project, provide attribution to original author and link back to original repository.

***

## Additional Resources

### Official Documentation Links

**Azure:**
- Azure Portal: portal.azure.com
- AKS Documentation: docs.microsoft.com/azure/aks
- Azure CLI Reference: docs.microsoft.com/cli/azure
- Azure Student: azure.microsoft.com/free/students

**Kubernetes:**
- Official Website: kubernetes.io
- kubectl Cheat Sheet: kubernetes.io/docs/reference/kubectl/cheatsheet
- Best Practices: kubernetes.io/docs/concepts/configuration/overview

**Terraform:**
- Official Website: terraform.io
- Azure Provider: registry.terraform.io/providers/hashicorp/azurerm
- Learn Tutorials: learn.hashicorp.com/terraform

**Docker:**
- Official Website: docker.com
- Docker Hub: hub.docker.com
- Documentation: docs.docker.com

### Learning Resources

**Free Courses:**
- Microsoft Learn: Free Azure courses with hands-on labs
- Kubernetes Academy: Free Kubernetes training
- Docker Curriculum: Docker basics and best practices
- Terraform Associate: HashiCorp certification prep

**Community Support:**
- Kubernetes Slack: kubernetes.slack.com
- Reddit DevOps: reddit.com/r/devops
- Stack Overflow: stackoverflow.com/questions/tagged/kubernetes
- GitHub Discussions: This repository's discussion forum

### Related Projects

Explore similar projects for learning:
- Awesome Kubernetes: Curated list of Kubernetes resources
- Terraform Azure Examples: Community Terraform configurations
- DevOps Roadmap: Comprehensive DevOps learning path

***

## Contact and Support

### Get Help

**Issues:** Encounter problems? Create detailed issue on GitHub Issues page including error messages and steps to reproduce.

**Questions:** Have questions about deployment or usage? Open discussion on GitHub Discussions.

**Email:** For private inquiries, email aravindanm@karunya.edu.in with detailed description.

### Stay Updated

**Watch Repository:** Click "Watch" on GitHub to receive notifications of updates and new releases.

**Star Project:** If you find this project useful, please star it on GitHub to show support and help others discover it.

**Share:** Share this project with friends, colleagues, and on social media if you found it valuable.

---



### Recent Updates

- Complete infrastructure automation with Terraform
- Kubernetes deployment with LoadBalancer service
- Multi-user authentication and authorization
- Admin panel for user management
- CI/CD pipeline with Jenkins
- Comprehensive documentation
- Security hardening with secrets management
- GitHub integration with secret scanning

### Future Enhancements

**Planned Features:**
- HTTPS with custom domain and SSL certificate
- Persistent storage for chat history
- Prometheus and Grafana monitoring
- Multiple AI model support
- Rate limiting and quota management
- Advanced logging with ELK stack
- Automated backups
- Multi-region deployment

**Under Consideration:**
- Helm chart packaging
- ArgoCD for GitOps workflow
- Service mesh with Istio
- Advanced security scanning
- Performance optimization
- Mobile application
- API documentation with Swagger

---

## Showcase and Portfolio

This project demonstrates comprehensive DevOps engineering capabilities including:

**Cloud Infrastructure:** Design and deploy scalable cloud architecture on Azure including managed Kubernetes, networking, and load balancing.

**Infrastructure as Code:** Automate infrastructure provisioning using Terraform with proper state management and version control.

**Container Orchestration:** Deploy and manage containerized applications on Kubernetes with proper configuration management, secrets handling, and service exposure.

**CI/CD Implementation:** Build automated pipelines using Jenkins for continuous integration and deployment with proper testing and verification.

**Security Best Practices:** Implement proper secrets management, access control, and security hardening throughout deployment.

**Documentation:** Create comprehensive technical documentation suitable for both development teams and end users.

**Problem Solving:** Troubleshoot and resolve real-world cloud and Kubernetes issues during deployment and operations.

Perfect for:
- DevOps Engineer portfolio projects
- Cloud Engineering demonstrations
- Kubernetes learning and practice
- CI/CD pipeline examples
- Academic project submissions
- Technical interview preparations

***

**Built with ❤️ using DevOps best practices**

**⭐ If you find this project useful, please star it on GitHub!**

***
