
# Complete DevOps Project - OpenWebUI on Azure Kubernetes Service

## Project Overview

This project demonstrates a complete end-to-end DevOps CI/CD pipeline deploying an AI-powered chat application (OpenWebUI) to Azure Kubernetes Service. The project integrates 12 industry-standard DevOps tools and showcases Infrastructure as Code, container orchestration, continuous integration and deployment, and cloud-native application development.

### What This Project Delivers

A production-ready, publicly accessible AI chat application deployed on Azure cloud with multi-user authentication, scalable Kubernetes infrastructure, and automated CI/CD pipeline. The application allows multiple users to create accounts and chat with Llama 3.1 AI model through Groq API.

### Live Application

Public URL: http://52.140.93.26 (when deployed)
- Multi-user chat interface
- AI-powered by Groq API (Llama 3.1-8b-instant)
- Secure authentication and authorization
- Admin panel for user management

---

## Project Architecture

### High-Level Architecture

This project uses a three-tier architecture:

**Development Layer (Your Local Machine):**
- Windows 11 system running development tools
- Docker Desktop hosting Jenkins for CI/CD
- PowerShell for command execution and automation
- Git for version control
- All infrastructure management tools (Terraform, kubectl, Azure CLI)

**Infrastructure Layer (Azure Cloud - Central India):**
- Azure Kubernetes Service (AKS) - Managed Kubernetes cluster
- Azure Virtual Network for networking
- Azure Load Balancer for public access
- Azure Managed Identity for security
- Public IP addresses for external access

**Application Layer (Running in Kubernetes):**
- OpenWebUI container running in Kubernetes pod
- Kubernetes Service (LoadBalancer type) for routing
- ConfigMap for application configuration
- Secret for API key storage
- Persistent volumes for data storage

### Data Flow

Users access the application through public IP address → Azure Load Balancer routes traffic → Kubernetes Service forwards to Pod → OpenWebUI container processes request → Groq API provides AI responses → Response returns to user

***

## Tools and Technologies (12 Total)

### Core DevOps Tools (5)

**Tool 1: Terraform**
- Purpose: Infrastructure as Code
- Role: Creates and manages Azure resources
- What it does: Provisions AKS cluster, resource groups, networking, and all infrastructure
- Location: terraform-aks folder
- Version: Latest stable
- Learning curve: Medium

**Tool 2: Kubernetes (AKS)**
- Purpose: Container orchestration
- Role: Manages containerized applications
- What it does: Schedules pods, handles scaling, manages networking, provides self-healing
- Location: Running in Azure cloud
- Version: 1.31.11
- Learning curve: Medium to High

**Tool 3: Docker**
- Purpose: Containerization
- Role: Packages applications and dependencies
- What it does: Runs OpenWebUI container in Kubernetes and Jenkins container locally
- Location: Kubernetes pod (Azure) and local PC
- Version: Latest stable
- Learning curve: Low to Medium

**Tool 4: Azure (Microsoft Azure)**
- Purpose: Cloud platform
- Role: Hosts all infrastructure
- What it does: Provides compute, storage, networking, and managed services
- Location: Central India region
- Subscription: Azure Student or Free Tier
- Learning curve: Medium

**Tool 5: Ansible**
- Purpose: Configuration management
- Role: Automates deployment (alternative method)
- What it does: Can deploy applications to Kubernetes using playbooks
- Location: ansible folder
- Status: Files prepared, optional usage
- Learning curve: Medium

### Supporting Tools (5)

**Tool 6: kubectl**
- Purpose: Kubernetes command-line tool
- Role: Manages Kubernetes resources
- What it does: Deploys applications, checks status, views logs, manages resources
- Location: Installed locally
- Version: Matches Kubernetes version
- Learning curve: Low to Medium

**Tool 7: Azure CLI**
- Purpose: Azure command-line interface
- Role: Manages Azure resources
- What it does: Authenticates, retrieves credentials, queries resources, manages services
- Location: Installed locally
- Version: Latest stable
- Learning curve: Low

**Tool 8: Git**
- Purpose: Version control system
- Role: Tracks code changes
- What it does: Manages project history, enables collaboration, integrates with CI/CD
- Location: Installed locally
- Version: Latest stable
- Learning curve: Low

**Tool 9: GitHub**
- Purpose: Code hosting platform
- Role: Stores project repository
- What it does: Hosts code, provides collaboration features, enables secret scanning
- Location: Cloud-based
- Repository: github.com/ARAVINDAN20/DevOpsProject
- Learning curve: Low

**Tool 10: Jenkins**
- Purpose: CI/CD automation server
- Role: Automates build and deployment
- What it does: Runs pipelines, verifies deployments, generates reports, automates testing
- Location: Docker container on local PC
- Port: 8080
- Learning curve: Medium

### Application Stack (2)

**Tool 11: PowerShell**
- Purpose: Scripting and automation
- Role: Command execution and orchestration
- What it does: Runs all deployment commands, creates files, manages system operations
- Location: Windows built-in
- Version: PowerShell 7 recommended
- Learning curve: Low to Medium

**Tool 12: OpenWebUI + Groq API**
- Purpose: Application and AI backend
- Role: Provides user interface and AI processing
- What it does:
  - OpenWebUI: Web interface for chat, user management, authentication
  - Groq API: Provides Llama 3.1-8b-instant AI model for responses
- Location: OpenWebUI in Kubernetes, Groq API external service
- Learning curve: Low for usage, Medium for configuration

***

## Prerequisites and Requirements

### Before You Start

You need the following accounts and subscriptions:

**Azure Account:**
- Sign up at portal.azure.com
- Recommended: Azure Student account (100 USD free credit)
- Alternative: Azure Free Tier (200 USD credit for 30 days)
- Credit card required for verification (not charged immediately)
- Verify email address before proceeding

**Groq API Account:**
- Sign up at console.groq.com
- Free tier available with rate limits
- Generate API key from dashboard
- Keep API key secure (never commit to Git)

**GitHub Account:**
- Sign up at github.com
- Free account sufficient
- Enable two-factor authentication recommended
- Create personal access token for authentication

**System Requirements:**
- Operating System: Windows 10/11 (64-bit)
- RAM: Minimum 8GB, Recommended 16GB
- Storage: At least 20GB free space
- Internet: Stable broadband connection
- Administrator access to install software
- Processor: Modern multi-core CPU

---

## Step-by-Step Setup Guide

### Phase 1: Azure Account Setup (15 minutes)

**Step 1: Create Azure Account**
- Visit portal.azure.com
- Click "Start free" or "Sign up"
- Use university email for Azure Student benefits
- Complete verification process
- Verify email address
- Add payment method (for verification only)

**Step 2: Verify Subscription**
- Login to Azure Portal
- Click on "Subscriptions" in left menu
- Confirm subscription is active
- Note your Subscription ID (needed later)
- Check free credits available

**Step 3: Create Resource Group (Optional Initial Setup)**
- Click "Create a resource"
- Search for "Resource group"
- Choose Central India region (or closest region)
- Name suggestion: openwebui-devops-rg
- Click "Review + create" then "Create"

### Phase 2: Tool Installation (30-45 minutes)

**Step 1: Install Windows Package Manager (if not already installed)**
- Open PowerShell as Administrator
- Windows 11 has winget pre-installed
- Windows 10: Download from Microsoft Store (App Installer)
- Verify installation: type "winget" and press Enter

**Step 2: Install Terraform**
- Open PowerShell as Administrator
- Run: winget install HashiCorp.Terraform
- Wait for installation to complete
- Verify: Open new PowerShell and type "terraform version"
- Should display Terraform version number

**Step 3: Install Azure CLI**
- In PowerShell Administrator
- Run: winget install Microsoft.AzureCLI
- Installation takes 3-5 minutes
- Close and reopen PowerShell after installation
- Verify: type "az version"
- Should display Azure CLI version

**Step 4: Install kubectl**
- In PowerShell
- Run: az aks install-cli
- Adds kubectl to system PATH
- Verify: type "kubectl version --client"
- Should display kubectl client version

**Step 5: Install Docker Desktop**
- Run: winget install Docker.DockerDesktop
- Installation takes 5-10 minutes
- Restart computer after installation
- Start Docker Desktop from Start menu
- Accept license agreement
- Wait for Docker engine to start (icon in system tray turns green)
- Verify: type "docker version"

**Step 6: Install Git**
- Run: winget install Git.Git
- Accept default options during installation
- Close and reopen PowerShell
- Verify: type "git version"
- Configure Git with your details (explained in Git Configuration section)

**Step 7: Install Visual Studio Code (Optional but Recommended)**
- Run: winget install Microsoft.VisualStudioCode
- Useful for editing configuration files
- Install extensions: YAML, Terraform, Kubernetes

### Phase 3: Azure Authentication (10 minutes)

**Step 1: Login to Azure**
- Open PowerShell
- Type: az login
- Browser window opens automatically
- Login with your Azure credentials
- Select correct tenant if multiple options appear
- PowerShell shows list of subscriptions

**Step 2: Set Active Subscription**
- Note your Subscription ID from PowerShell output
- Run: az account set --subscription YOUR_SUBSCRIPTION_ID
- Verify: az account show
- Confirm correct subscription is active

**Step 3: Configure Azure CLI Defaults (Optional)**
- Set default location: az configure --defaults location=centralindia
- Set default resource group: az configure --defaults group=openwebui-aks-rg
- These reduce typing in future commands

### Phase 4: Project Setup (15 minutes)

**Step 1: Create Project Directory**
- Open PowerShell
- Navigate to desired location (example: cd E:$$
- Create directory: mkdir DevOpsProject
- Navigate into it: cd DevOpsProject

**Step 2: Clone or Download Project**
- If using Git: git clone https://github.com/ARAVINDAN20/DevOpsProject.git
- Or: Download ZIP from GitHub and extract
- Navigate into project folder

**Step 3: Initialize Git (if creating from scratch)**
- In project folder: git init
- Configure user: git config user.name "YourGitHubUsername"
- Configure email: git config user.email "your.email@example.com"
- Create .gitignore file (content provided in Security Configuration section)

**Step 4: Understand Project Structure**
- terraform-aks: Contains AKS infrastructure code
- kubernetes: Contains Kubernetes deployment manifests
- jenkins: Contains CI/CD pipeline configuration
- ansible: Contains automation playbooks (optional usage)
- app: Contains application configuration files

### Phase 5: Environment Configuration (10 minutes)

**Step 1: Create Environment File**
- In project root, create file named ".env"
- Never commit this file to Git (already in .gitignore)
- Use .env.example as template

**Step 2: Environment Variables to Configure**

Required variables for .env file:

**AZURE_SUBSCRIPTION_ID**
- Purpose: Identifies your Azure subscription
- How to get: Run "az account show" and copy "id" field
- Format: 8-4-4-4-12 character UUID
- Example: 9be014ac-1eb6-420b-8d92-f75eb8bb3d68

**GROQ_API_KEY**
- Purpose: Authenticates with Groq AI service
- How to get: Login to console.groq.com → API Keys → Create New Key
- Format: Starts with "gsk_"
- Keep this SECRET - never commit to Git

**RESOURCE_GROUP**
- Purpose: Identifies Azure resource group
- Value: openwebui-aks-rg
- Can be customized to your preference

**AKS_CLUSTER_NAME**
- Purpose: Names your Kubernetes cluster
- Value: openwebui-aks
- Can be customized to your preference

**Step 3: Create .env.example Template**
- Copy .env file
- Replace actual values with placeholders
- This template goes in Git for others to know what's needed
- Example content: "GROQ_API_KEY=your_groq_api_key_here"

### Phase 6: Terraform Infrastructure Deployment (20 minutes)

**Step 1: Navigate to Terraform Directory**
- Open PowerShell in project root
- Change directory: cd terraform-aks
- List files: dir (should see main.tf, provider.tf)

**Step 2: Initialize Terraform**
- Run: terraform init
- Downloads Azure provider plugins
- Creates .terraform directory
- Shows "Terraform has been successfully initialized"
- Takes 1-2 minutes

**Step 3: Validate Configuration**
- Run: terraform validate
- Checks syntax and configuration
- Should show "Success! The configuration is valid"
- If errors appear, check file syntax

**Step 4: Preview Changes**
- Run: terraform plan
- Shows what will be created
- Review output carefully
- Should show resources like AKS cluster, node pool, networking
- No actual changes made yet

**Step 5: Apply Configuration**
- Run: terraform apply
- Type "yes" when prompted
- Creates Azure resources
- Takes 8-12 minutes for AKS cluster
- Do not interrupt this process
- Wait for "Apply complete!" message

**Step 6: Verify Deployment**
- Run: terraform output
- Shows cluster name, endpoint, and other details
- Note the cluster_name value (openwebui-aks)

### Phase 7: Kubernetes Configuration (10 minutes)

**Step 1: Get AKS Credentials**
- In PowerShell: az aks get-credentials --resource-group openwebui-aks-rg --name openwebui-aks --overwrite-existing
- Downloads cluster configuration
- Saves to C:\Users\YourUsername\.kube\config
- Merges with existing kubectl config

**Step 2: Verify Cluster Connection**
- Run: kubectl get nodes
- Should show one node with "Ready" status
- Node name format: aks-default-XXXXX-vmss000000
- Shows Kubernetes version 1.31.11

**Step 3: Check Available Namespaces**
- Run: kubectl get namespaces
- Shows default namespaces: default, kube-system, kube-public, kube-node-lease
- We will create "openwebui" namespace

### Phase 8: Application Deployment (15 minutes)

**Step 1: Navigate to Kubernetes Directory**
- cd ../kubernetes (from terraform-aks directory)
- Or: cd E:\DevOpsProject\kubernetes
- List files: dir

**Step 2: Review Deployment File**
- Open openwebui-public.yaml in text editor
- Verify Groq API key placeholder
- Check resource limits (1GB RAM request, 2GB limit)
- Verify service type is LoadBalancer

**Step 3: Update Secret with Real API Key**
- Locate Secret section in YAML file
- Replace "YOUR_GROQ_API_KEY_HERE" with actual key from .env file
- Or: Create secret separately using kubectl command
- Alternative: kubectl create secret generic groq-api-key --from-literal=api-key=YOUR_KEY -n openwebui

**Step 4: Deploy Application**
- Run: kubectl apply -f openwebui-public.yaml
- Creates namespace, secret, configmap, deployment, and service
- Shows "created" for each resource
- Takes 30 seconds to apply

**Step 5: Monitor Pod Startup**
- Run: kubectl get pods -n openwebui -w
- Watch status change from ContainerCreating to Running
- Wait for READY column to show 1/1
- Takes 2-4 minutes (downloads 1.7GB container image)
- Press Ctrl+C when pod is Running

**Step 6: Check Service Status**
- Run: kubectl get svc -n openwebui
- Look for EXTERNAL-IP column
- Initially shows "pending"
- Check every 30 seconds: kubectl get svc -n openwebui
- Takes 2-5 minutes for Azure to assign public IP
- Note the IP address when it appears (example: 52.140.93.26)

**Step 7: Verify Application Health**
- Run: kubectl get pods -n openwebui
- Status should be "Running" and READY should be "1/1"
- Check logs: kubectl logs -n openwebui -l app=openwebui --tail=50
- Should see "INFO: Started server process"

### Phase 9: Access Application (5 minutes)

**Step 1: Get Public URL**
- External IP from previous step
- Format: http://EXTERNAL_IP
- Example: http://52.140.93.26

**Step 2: Open in Browser**
- Open web browser
- Navigate to http://EXTERNAL_IP
- Should load OpenWebUI interface
- May take 30 seconds on first access

**Step 3: Create Admin Account**
- Click "Sign up" button
- Enter your details:
  - Name: Your full name
  - Email: Your email address
  - Password: Strong password (save this!)
- First user becomes administrator automatically
- Click "Create account"

**Step 4: Test AI Chat**
- Login with created credentials
- Type a message: "Hello, introduce yourself"
- Should receive response from Llama 3.1 AI model
- If no response, check Groq API key configuration

**Step 5: Access Admin Panel**
- Click your profile icon (top right)
- Select "Admin Panel"
- View users, settings, and system information
- Configure settings as needed

### Phase 10: Jenkins Setup (20 minutes)

**Step 1: Start Jenkins Container**
- Open new PowerShell window
- Ensure Docker Desktop is running
- Run Jenkins container command (create docker run command with volume and port mappings)
- Container name: jenkins
- Ports: 8080 for web UI, 50000 for agents
- Takes 2-3 minutes to start

**Step 2: Get Initial Admin Password**
- Run: docker exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword
- Copy the password displayed (example: e8840f4862e34605aac36b2cb4ca80f6)
- Keep this for next step

**Step 3: Access Jenkins**
- Open browser
- Navigate to http://localhost:8080
- Paste admin password
- Click "Continue"

**Step 4: Install Plugins**
- Select "Install suggested plugins"
- Wait 3-5 minutes for installation
- Includes Git, Pipeline, and other essential plugins

**Step 5: Create Admin User**
- Username: admin (or your choice)
- Password: Choose strong password
- Full name: Your name
- Email: Your email
- Click "Save and Continue"

**Step 6: Configure Jenkins URL**
- Keep default: http://localhost:8080/
- Click "Save and Finish"
- Click "Start using Jenkins"

**Step 7: Create Pipeline**
- Click "New Item"
- Name: DevOps-Production-Pipeline
- Type: Pipeline
- Click "OK"

**Step 8: Configure Pipeline**
- Description: Add project description
- Enable "Discard old builds" - 30 days, 10 builds
- Check "GitHub project" - add repository URL
- Definition: Pipeline script
- Paste pipeline code from jenkins/Jenkinsfile
- Enable "Use Groovy Sandbox"
- Click "Save"

**Step 9: Run First Build**
- Click "Build Now"
- Watch build in "Build History"
- Click on build number
- Click "Console Output"
- Verify all stages complete successfully

### Phase 11: Git and GitHub Integration (15 minutes)

**Step 1: Configure Git Locally**
- Set username: git config --global user.name "YourGitHubUsername"
- Set email: git config --global user.email "your.email@domain.com"
- Verify: git config --list

**Step 2: Create GitHub Repository**
- Login to github.com
- Click "New repository"
- Name: DevOpsProject
- Description: Complete DevOps pipeline with 12 tools
- Public or Private: Your choice
- Do not initialize with README (we have our own)
- Click "Create repository"

**Step 3: Prepare Local Repository**
- In project directory: git init
- Create .gitignore file with proper exclusions
- Add files: git add .
- Commit: git commit -m "Initial commit: Complete DevOps project"

**Step 4: Link to GitHub**
- Add remote: git remote add origin https://github.com/YOURUSERNAME/DevOpsProject.git
- Set branch: git branch -M main
- Push: git push -u origin main
- Enter GitHub credentials when prompted

**Step 5: Verify on GitHub**
- Refresh GitHub repository page
- Should see all files uploaded
- README should display properly
- Check .gitignore is working (no secrets visible)

---

## Security Best Practices

### Secrets Management

**Never Commit Secrets:**
- API keys must never be in Git
- Use .env file for local secrets
- Add .env to .gitignore
- Use Kubernetes Secrets for production
- Use .env.example as template with placeholders

**Kubernetes Secrets:**
- Store sensitive data encrypted
- Never hardcode in YAML files
- Create secrets separately from deployments
- Use kubectl create secret commands
- Or use Azure Key Vault integration

**GitHub Secret Scanning:**
- GitHub automatically scans for exposed secrets
- Will block push if secrets detected
- Remove secrets before committing
- Use environment variables instead

### Access Control

**Azure:**
- Use least privilege principle
- Create separate user accounts for team members
- Use Azure Active Directory for authentication
- Enable multi-factor authentication
- Rotate credentials regularly

**Kubernetes:**
- Use namespaces for isolation
- Apply RBAC (Role-Based Access Control)
- Limit service account permissions
- Use network policies
- Enable audit logging

**Jenkins:**
- Change default admin password immediately
- Create separate user accounts
- Use credentials plugin for secrets
- Enable CSRF protection
- Configure authorization strategy

***

## Troubleshooting Guide

### Common Issues and Solutions

**Issue: Terraform apply fails with quota errors**
Solution: Azure free tier has limited vCPUs. Stop existing VMs or request quota increase in Azure portal under "Quotas"

**Issue: kubectl commands fail with "Unable to connect"**
Solution: Re-run az aks get-credentials command. Check Azure authentication with az account show

**Issue: Pod stuck in ContainerCreating status**
Solution: Check events with kubectl describe pod. Usually network or image pull issues. Verify internet connectivity

**Issue: Pod shows OOMKilled status**
Solution: Insufficient memory. Increase memory limits in deployment YAML. Current: 2GB limit may need increase

**Issue: LoadBalancer IP stays pending**
Solution: Azure may have IP quota limit. Check az network public-ip list. May need to use different region or delete unused IPs

**Issue: Application loads but AI not responding**
Solution: Check Groq API key is correct. Verify secret: kubectl get secret groq-api-key -n openwebui -o yaml. Check API rate limits on Groq console

**Issue: Jenkins unable to run kubectl commands**
Solution: Jenkins container needs kubeconfig mounted. Or run Jenkins on same machine with kubectl configured

**Issue: Docker Desktop won't start**
Solution: Check Hyper-V is enabled in Windows Features. Restart computer. Check for Windows updates. Ensure no other virtualization software conflicts

**Issue: Terraform state file locked**
Solution: Another terraform process may be running. Wait and retry. If stuck, check for .terraform.tfstate.lock.info file and remove if safe

**Issue: Azure CLI authentication expires**
Solution: Run az login again. Check subscription: az account show. Set correct subscription if multiple exist

***

## Maintenance and Operations

### Daily Operations

**Check Application Health:**
- kubectl get pods -n openwebui
- Verify pod status is Running
- Check READY column shows 1/1
- Review logs: kubectl logs -n openwebui -l app=openwebui --tail=100

**Monitor Resource Usage:**
- kubectl top nodes (shows node CPU/memory)
- kubectl top pods -n openwebui (shows pod resources)
- Check Azure portal for cost tracking

**Backup Considerations:**
- User data stored in pod (ephemeral by default)
- For production: add persistent volume
- Export chat histories regularly
- Backup Terraform state files

### Scaling Operations

**Scale Pods Horizontally:**
- Increase replicas: kubectl scale deployment openwebui -n openwebui --replicas=3
- Verify: kubectl get pods -n openwebui
- LoadBalancer distributes traffic automatically

**Scale Nodes Vertically:**
- Update Terraform main.tf with larger VM size
- Run terraform apply
- AKS will replace node gradually

**Enable Autoscaling:**
- Configure Horizontal Pod Autoscaler (HPA)
- Set CPU threshold for scaling
- Configure Cluster Autoscaler for nodes

### Updates and Upgrades

**Update Application:**
- Edit deployment YAML with new image version
- Apply: kubectl apply -f openwebui-public.yaml
- Kubernetes performs rolling update
- Zero downtime for users

**Update Kubernetes Version:**
- Check available versions: az aks get-upgrades
- Upgrade: az aks upgrade --kubernetes-version 1.XX.XX
- Takes 20-30 minutes
- Nodes upgraded one by one

**Update Infrastructure:**
- Modify Terraform files
- Run terraform plan to preview
- Apply changes: terraform apply
- Terraform manages updates incrementally

### Cost Management

**Monitor Costs:**
- Check Azure Cost Management dashboard
- Set up budget alerts
- Review resource utilization

**Cost Optimization:**
- Stop AKS cluster when not in use: az aks stop
- Start when needed: az aks start
- Use spot instances for non-production
- Delete unused resources

**Estimated Monthly Costs:**
- AKS Control Plane: Free
- Node (D2s_v3): Approximately 70-80 USD per month
- Load Balancer: Approximately 5 USD per month
- Public IP: Approximately 3 USD per month
- Total: Around 80-90 USD per month

***

## Project Structure

### Directory Organization

**Root Directory:**
- .env: Environment variables (not in Git)
- .env.example: Template for environment variables
- .gitignore: Specifies files to exclude from Git
- README.md: Project overview and quick start
- DEPLOYMENT_GUIDE.md: This comprehensive guide
- PROJECT_COMPLETION_REPORT.md: Project summary

**terraform-aks Directory:**
- main.tf: Main infrastructure configuration
- provider.tf: Azure provider setup
- aks-info.txt: Deployment notes
- Purpose: Creates AKS cluster and networking

**kubernetes Directory:**
- openwebui-public.yaml: Production deployment manifest
- openwebui-fixed.yaml: Alternative configuration
- openwebui-complete.yaml: Complete resource definitions
- Purpose: Kubernetes resource definitions

**jenkins Directory:**
- Jenkinsfile: CI/CD pipeline definition
- Purpose: Automated build and deployment scripts

**ansible Directory:**
- inventory/hosts.ini: Ansible inventory file
- playbooks/deploy-openwebui.yaml: Deployment playbook
- Purpose: Alternative deployment automation

**app Directory:**
- cloud-init.yaml: VM initialization script
- Purpose: Application configuration templates

***

## Testing and Verification

### System Testing

**Infrastructure Tests:**
- Verify Terraform state: terraform show
- Check Azure resources: az resource list --resource-group openwebui-aks-rg
- Validate networking: az network vnet list

**Kubernetes Tests:**
- Node health: kubectl get nodes
- Pod health: kubectl get pods --all-namespaces
- Service connectivity: kubectl get svc --all-namespaces
- DNS resolution: kubectl run -it --rm debug --image=busybox --restart=Never -- nslookup kubernetes.default

**Application Tests:**
- Access public URL
- Create test user account
- Send chat messages
- Verify AI responses
- Test admin panel functionality
- Check multi-user isolation

**Pipeline Tests:**
- Run Jenkins pipeline
- Verify all stages pass
- Check console output
- Validate deployment report

### Performance Testing

**Load Testing:**
- Use multiple browser sessions
- Test concurrent users
- Monitor pod resource usage
- Check response times

**Stress Testing:**
- Send many rapid requests
- Monitor pod memory
- Check for OOMKills
- Verify auto-restart functionality

---

## Advanced Configuration

### Custom Domain Setup

To use custom domain instead of IP address:
- Register domain name (example: myapp.example.com)
- Create Azure DNS zone
- Configure A record pointing to LoadBalancer IP
- Update Ingress or use Azure Application Gateway
- Add SSL certificate for HTTPS

### SSL/TLS Configuration

For production security:
- Obtain SSL certificate (Let's Encrypt free option)
- Create Kubernetes secret with certificate
- Deploy Ingress controller with TLS
- Update Service to use Ingress
- Force HTTPS redirect

### Monitoring Setup

For advanced monitoring:
- Deploy Prometheus for metrics
- Deploy Grafana for visualization
- Configure alerting rules
- Set up log aggregation with ELK stack
- Enable Azure Monitor integration

### Backup and Disaster Recovery

For production deployments:
- Configure persistent volumes for data
- Set up automated backups
- Create disaster recovery plan
- Document recovery procedures
- Test restore process regularly

***

## Frequently Asked Questions

**Q: Can I use a different cloud provider?**
A: Yes, but requires modifying Terraform provider and configurations. AWS would use EKS, GCP would use GKE

**Q: How do I add more AI models?**
A: Access admin panel, go to Settings > Connections, add additional Groq models or other OpenAI-compatible APIs

**Q: Is this production-ready?**
A: Basic setup yes, but for production add persistent storage, monitoring, backups, SSL, and implement security hardening

**Q: How many users can this support?**
A: With 1 pod and current resources, approximately 10-20 concurrent users. Scale pods for more users

**Q: What if I exceed Groq API rate limits?**
A: Upgrade Groq plan or add additional API keys with round-robin distribution

**Q: Can I deploy on-premises?**
A: Yes, replace AKS with self-hosted Kubernetes cluster. Requires more infrastructure management

**Q: How do I delete everything?**
A: Run terraform destroy in terraform-aks directory. Manually delete any remaining Azure resources

**Q: Can team members collaborate?**
A: Yes, share GitHub repository. Each member needs own Azure credentials and environment setup

***

## Additional Resources

### Official Documentation

**Azure:**
- Azure Portal: portal.azure.com
- AKS Documentation: docs.microsoft.com/azure/aks
- Azure CLI Reference: docs.microsoft.com/cli/azure

**Kubernetes:**
- Official Site: kubernetes.io
- kubectl Reference: kubernetes.io/docs/reference/kubectl
- Best Practices: kubernetes.io/docs/concepts

**Terraform:**
- Official Site: terraform.io
- Azure Provider: registry.terraform.io/providers/hashicorp/azurerm
- Tutorials: learn.hashicorp.com

### Community Support

**GitHub Repository:**
- Issues: Report bugs or ask questions
- Discussions: Share experiences and solutions
- Pull Requests: Contribute improvements

**Learning Resources:**
- Microsoft Learn: Free Azure courses
- Kubernetes Academy: Free K8s training
- Docker Hub: Container image documentation
- Terraform Registry: Module documentation

***

## Project Credits and License

**Author:** Aravind (ARAVINDAN20)
**Email:** aravindanm@karunya.edu.in
**GitHub:** github.com/ARAVINDAN20/DevOpsProject
**Date:** October 2025

**Technologies Used:**
- Terraform by HashiCorp
- Kubernetes by Cloud Native Computing Foundation
- Docker by Docker Inc
- Azure by Microsoft
- OpenWebUI by open-webui community
- Groq API by Groq Inc

**License:** This project is for educational purposes. Respect all third-party licenses and terms of service

**Acknowledgments:**
- Thanks to open-source community
- Azure Student Program for cloud credits
- Groq for free API access
- Kubernetes and Cloud Native community

***

## Project Timeline and Milestones

**Phase 1 - Planning (1 hour):**
- Research tools and technologies
- Design architecture
- Plan deployment strategy

**Phase 2 - Setup (2 hours):**
- Install all tools
- Configure Azure account
- Setup development environment

**Phase 3 - Infrastructure (2 hours):**
- Write Terraform configurations
- Deploy AKS cluster
- Configure networking

**Phase 4 - Application (1 hour):**
- Create Kubernetes manifests
- Deploy application
- Configure services

**Phase 5 - CI/CD (1 hour):**
- Setup Jenkins
- Create pipeline
- Automate deployments

**Phase 6 - Testing (1 hour):**
- Verify all components
- Test functionality
- Document issues

**Phase 7 - Documentation (2 hours):**
- Write comprehensive guides
- Create README
- Document troubleshooting

**Total Time Investment:** Approximately 10 hours from start to complete documentation

***

## Success Criteria

Your project is successful when:
- AKS cluster running in Azure
- OpenWebUI accessible via public IP
- Multiple users can create accounts
- AI chat responding correctly
- Jenkins pipeline executing successfully
- All 12 tools integrated and functional
- Code committed to GitHub
- Documentation complete
- Application stable and responsive

***

## Next Steps and Future Enhancements

**Immediate Next Steps:**
- Complete all deployment phases
- Test thoroughly with multiple users
- Document any custom configurations
- Share with friends for testing
- Prepare presentation materials

**Future Enhancements:**
- Add HTTPS with custom domain
- Implement persistent storage
- Set up monitoring and alerting
- Add more AI models
- Create mobile-responsive interface
- Implement rate limiting
- Add user analytics dashboard
- Configure automated backups
- Set up staging environment
- Implement infrastructure tests

**Learning Opportunities:**
- Explore advanced Kubernetes features
- Learn Helm for package management
- Study service mesh (Istio)
- Investigate GitOps with ArgoCD
- Explore policy enforcement with OPA
- Learn advanced Terraform modules
- Study Kubernetes operators
- Explore multi-cluster deployments

***

## Conclusion

This comprehensive guide provides everything needed to deploy a production-grade DevOps project. By following these instructions, you will have hands-on experience with 12 industry-standard tools and a working cloud application. The knowledge gained applies to real-world enterprise deployments and demonstrates proficiency in modern DevOps practices.

Remember: Practice makes perfect. Don't hesitate to experiment, break things, and rebuild. Every error is a learning opportunity. The skills developed here are valuable for DevOps engineering careers.

Good luck with your deployment!

***

**Document Version:** 1.0  
**Last Updated:** October 29, 2025  
**Status:** Complete and Ready for Use
