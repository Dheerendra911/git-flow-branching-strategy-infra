<<<<<<< HEAD
# NextOps Azure Infrastructure

Ye project Terraform modules ka use karke Azure Resource Group, Virtual Network,
Subnet, Network Security Group aur Linux Virtual Machine create karta hai.

## Project Structure

```text
nextops_infra/
|-- module/
|   |-- azurerm_resource_group/
|   |-- azurerm_Virtual_network/
|   |-- azurerm_Subnet/
|   |-- azurerm_network_security_group/
|   `-- azurerm_virtual_machine/
`-- Environment/
    |-- dev/
    |-- prod/
    `-- qa/
```

Har environment directory mein ye files hoti hain:

- `main.tf`: Modules ko call karta hai.
- `provider.tf`: AzureRM provider aur remote backend configuration.
- `variable.tf`: Input variables.
- `terraform.tfvars`: Environment-specific values.

## Requirements

- Terraform `>= 1.5.0`
- Azure CLI
- Azure subscription access
- Azure Storage account aur container for Terraform state

## Azure Login

Terraform run karne se pehle Azure CLI mein login karein:

```powershell
az login
az account set --subscription "<SUBSCRIPTION_ID>"
```

Backend Azure AD authentication use karta hai. Logged-in identity ko storage
account container par Blob Data Contributor permission hona chahiye.

## Backend Configuration

Current backend settings:

- Storage account: `patelstg22`
- Container: `patelcont`
- Authentication: Azure AD
- Dev state key: `dev.tfstate`
- Prod state key: `prod.tfstate`
- QA state key: `terraform.tfstate`

Har environment ka state key alag hai, isliye Dev, Prod aur QA state files
independently manage hoti hain.

## Variables

Main input variables:

- `rgs`: Resource groups
- `vnets`: Virtual networks
- `subnets`: Subnets
- `nsgs`: Network security groups aur rules
- `vms`: Linux virtual machines
- `admin_password`: VM administrator password

`admin_password` sensitive variable hai. Real password `terraform.tfvars` mein
commit na karein. PowerShell environment variable use karein:

```powershell
$env:TF_VAR_admin_password = "<SECURE_PASSWORD>"
```

## Terraform Commands

Dev environment:

```powershell
cd .\Environment\dev
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply
```

Prod environment:

```powershell
cd .\Environment\prod
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply
```

QA environment:

```powershell
cd .\Environment\qa
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply
```

Resources delete karne ke liye:

```powershell
terraform destroy
```

## Resource Dependency

Terraform module order:

1. Resource Group
2. Virtual Network
3. Subnet
4. Network Security Group
5. Virtual Machine

Subnet IDs module output se NSG association aur VM NIC configuration mein
pass kiye jate hain.

## Important Notes

- Production apply karne se pehle `terraform plan` carefully review karein.
- `terraform.tfvars` mein real credentials ya secrets commit na karein.
- Azure resource names globally unique ho sakte hain, especially storage
  account names.
- VM password strong aur secure hona chahiye.
=======
# git-flow-branching-strategy-infra
>>>>>>> 9af9d9e9738a50962d8272c48d404bbb07ba9970
