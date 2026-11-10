# Project Report: Multi-Cloud Infrastructure Deployment

## Abstract
This project uses Terraform (Infrastructure as Code) to provision basic networking resources independently in AWS and Microsoft Azure. It demonstrates reusable modules, provider configuration, variables, outputs, and version control.

## Problem statement
Manual cloud-console setup can be repetitive and difficult to reproduce. Terraform describes infrastructure in code so changes can be reviewed, validated, planned, applied, and destroyed consistently.

## Objectives
1. Learn Terraform's core workflow.
2. Define AWS and Azure infrastructure as code.
3. Keep provider-specific configurations separate.
4. Reuse modules and pass values through variables.
5. Verify infrastructure through outputs.
6. Store source code and documentation in GitHub.

## Tools
Terraform, AWS provider, AzureRM provider, AWS CLI, Azure CLI, Git, GitHub, and PowerShell.

## AWS implementation
The AWS root configuration calls a reusable module that creates a VPC, public subnet, internet gateway, route table, and route-table association.

## Azure implementation
The Azure root configuration calls a reusable module that creates a resource group, virtual network, and subnet.

## Workflow
1. Configure cloud CLI credentials.
2. Run `terraform init`.
3. Run `terraform fmt -recursive` and `terraform validate`.
4. Review `terraform plan`.
5. Run `terraform apply` only after approval.
6. Verify outputs and resources in the cloud console.
7. Run `terraform destroy` when finished.

## Testing
Formatting, validation, and planning check the Terraform configuration and proposed changes. They do not prove that cloud credentials, permissions, quotas, or regional availability are correct.

## Security and cost
Never commit credentials, real `.tfvars`, or state files. Use least-privilege identities. Review provider pricing and the plan before applying. Destroy learning resources after use and verify that billable resources are gone.

## Expected result
After successful deployment, AWS outputs a VPC ID and subnet ID. Azure outputs a resource group name, virtual network ID, and subnet ID. Record actual results only after you have run and verified the deployments.

## Conclusion and limitations
This project demonstrates multi-cloud Infrastructure as Code foundations. It provisions independent networks; it does not connect AWS and Azure. It is a learning starter, not a production-ready architecture. Production improvements include remote state, locking, security controls, environment separation, monitoring, and policy checks.
