# Multi-Cloud Infrastructure Deployment with Terraform

## Project overview
This beginner project uses Terraform (Infrastructure as Code) to provision basic networking resources independently in AWS and Microsoft Azure. It demonstrates separate provider configurations, reusable modules, variables, outputs, validation, planning, and GitHub version control.

> **Cost and safety:** Cloud resources may incur charges. Use a learning account, review every plan, and destroy resources after practice. This starter does not create a network connection between AWS and Azure.

## Architecture
```text
GitHub repository
       |
  Terraform code
       |
  +----+----+
  |         |
 AWS      Azure
 provider provider
  |         |
 aws-network azure-network
 module      module
  |         |
 VPC, subnet,   Resource group,
 IGW, route     VNet, subnet
 table
```

## Prerequisites
- Windows 11 and PowerShell
- Git and Terraform CLI
- AWS account + AWS CLI credentials (for AWS steps)
- Azure account + Azure CLI login (for Azure steps)

Check installations:
```powershell
git --version
terraform -version
aws --version
az version
```
Install Terraform: https://developer.hashicorp.com/terraform/install  
Install AWS CLI: https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html  
Install Azure CLI: https://learn.microsoft.com/cli/azure/install-azure-cli

## Folder structure
```text
Multi-Cloud-Infrastructure-Deployment/
├── README.md
├── .gitignore
├── aws/                 # AWS root configuration
├── azure/               # Azure root configuration
├── modules/
│   ├── aws-network/     # Reusable AWS network resources
│   └── azure-network/   # Reusable Azure network resources
└── docs/
    ├── PROJECT_REPORT.md
    ├── COMMANDS.md
    
```

## AWS deployment
Configure credentials without putting keys in source files:
```powershell
aws configure
aws sts get-caller-identity
cd aws
Copy-Item terraform.tfvars.example terraform.tfvars
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```
Review the plan and type `yes` only if you approve the resources and possible charges. Outputs include VPC and subnet IDs.

Clean up when finished:
```powershell
terraform destroy
```
Review the destroy plan before confirming.

## Azure deployment
Sign in and check the active subscription:
```powershell
az login
az account show
```
Then run:
```powershell
cd ..\azure
Copy-Item terraform.tfvars.example terraform.tfvars
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```
Review the plan before confirming. Outputs include the resource group name, VNet ID, and subnet ID.

Clean up:
```powershell
terraform destroy
```

## Terraform safety
- Run `terraform plan` before `terraform apply`.
- Never commit credentials, real `.tfvars`, `.tfstate`, or `.terraform/`.
- State can contain sensitive information. This starter uses local state for learning; protect it and never upload it publicly.
- For team/production use, configure a secured remote backend with access control, encryption, and locking.
- Use least-privilege identities and check regional pricing/free-tier eligibility.

## Upload to GitHub
Create a **new empty** GitHub repository named `Multi-Cloud-Infrastructure-Deployment`. Do not initialize it with a README or `.gitignore`; this folder already contains them.

From the project root:
```powershell
git init
git add .
git status
git commit -m "Add multi-cloud Terraform project"
git branch -M main
git remote add origin https://github.com/YOUR-GITHUB-USERNAME/Multi-Cloud-Infrastructure-Deployment.git
git push -u origin main
```
Replace `YOUR-GITHUB-USERNAME` with your actual username.

If `origin` already exists, update it:
```powershell
git remote set-url origin https://github.com/YOUR-GITHUB-USERNAME/Multi-Cloud-Infrastructure-Deployment.git
```
Verify:
```powershell
git remote -v
git status
```

## Read README.md
In PowerShell:
```powershell
Get-Content README.md
```
In VS Code:
```powershell
code .
```
Open `README.md` in Explorer. After pushing, GitHub automatically displays README.md on the repository home page.

## Portfolio screenshots
Capture your own screenshots after completing each step:
1. Project folders in VS Code.
2. `terraform version`.
3. Successful `terraform init`.
4. Successful `terraform validate`.
5. `terraform plan` summary (hide account IDs and sensitive details).
6. AWS VPC/subnet in AWS Console, if deployed.
7. Azure VNet/subnet in Azure Portal, if deployed.
8. GitHub repository showing README.md.

Do not claim deployment unless you actually ran and verified it.

## Interview explanation
"I built a learning project using Terraform to provision basic networking independently in AWS and Azure. I separated each provider's root configuration and used reusable modules. In AWS, the module creates a VPC, public subnet, internet gateway, and route table. In Azure, it creates a resource group, virtual network, and subnet. I use init, fmt, validate, plan, and apply to manage infrastructure, and destroy to clean up. I store the code and documentation in GitHub."

## Future improvements
Add private subnets, security groups/NSGs, remote state and locking, separate dev/test/prod variables, and GitHub Actions for Terraform formatting and validation.
