# Terraform and Git Commands (PowerShell)

## Check tools
```powershell
terraform -version
aws --version
az version
git --version
```
Shows installed command-line tool versions.

## AWS login/configuration
```powershell
aws configure
aws sts get-caller-identity
```
Configure the standard AWS CLI profile and check the active identity. Do not paste access keys into source code or chat.

## Azure login
```powershell
az login
az account show
```
Sign in through the browser and check the active subscription.

## Terraform workflow
```powershell
terraform init
```
Initializes the folder and downloads provider plugins.

```powershell
terraform fmt -recursive
```
Formats Terraform files in this folder and subfolders.

```powershell
terraform validate
```
Checks configuration syntax and consistency.

```powershell
terraform plan
```
Previews proposed infrastructure changes.

```powershell
terraform apply
```
Applies the reviewed changes. Confirm only when you approve the plan and costs.

```powershell
terraform output
```
Displays configured output values.

```powershell
terraform destroy
```
Plans removal of resources tracked in the current state. Review carefully before confirming.

## GitHub upload (run from project root)
```powershell
git init
git add .
git status
git commit -m "Add multi-cloud Terraform project"
git branch -M main
git remote add origin https://github.com/YOUR-GITHUB-USERNAME/Multi-Cloud-Infrastructure-Deployment.git
git push -u origin main
```
Replace the placeholder username. If origin already exists:
```powershell
git remote -v
git remote set-url origin https://github.com/YOUR-GITHUB-USERNAME/Multi-Cloud-Infrastructure-Deployment.git
```

## Read README
```powershell
Get-Content README.md
```
