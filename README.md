# Terraform IaC Starter — **ESXi provider** (josenk/esxi)

Deze repo gebruikt `josenk/esxi` provider.
Studenten werken met **desired state**, **idempotency** en **immutable changes** door VMs te declareren op een ESXi-host via een OVF/OVA.

> ⚠️ Vereisten
> - Toegang tot een **ESXi host** (hostname/IP, user, password)
> - Bekende **datastore**- en **netwerk**-namen op die host
> - Een **OVF/OVA** die door ESXi gelezen kan worden (lokaal pad op ESXi of URL)
> - Terraform 1.3+

## Quickstart

```bash
# Dev-omgeving
cd environments/dev
terraform init
terraform plan
terraform apply -auto-approve

# Controleer in je ESXi UI dat de VM(s) bestaan.
# Run daarna nogmaals:
terraform plan     # verwacht: No changes
```

## Structuur

```
terraform-esxi-iac-starter/
├── environments/
│   ├── dev/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── versions.tf
│   │   └── terraform.tfvars.example
│   └── prod/
│       ├── main.tf
│       ├── variables.tf
│       ├── versions.tf
│       └── terraform.tfvars.example
├── modules/
│   └── vm_from_ovf/
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       ├── metadata.yaml
│       └── userdata.yaml
├── docs/
│   ├── assignments.md
└── README.md
```

## Opdrachten
Zie `docs/assignments.md` voor stap-voor-stap opdrachten (worked example → variaties → drift).
