# Opdrachten — Terraform Intro (ESXi)

## Opdracht 1 — Worked example: 1 VM uitrollen
**Doel**: Declaratieve configuratie uitvoeren en idempotent gedrag zien.
1. Ga naar `environments/dev` en kopieer `terraform.tfvars.example` naar `terraform.tfvars`. Vul jouw ESXi-gegevens, datastore, netwerk en `ovf_file` in.
2. Run: `terraform init`, `terraform plan`, `terraform apply -auto-approve`.
3. Check in de ESXi UI dat de VM bestaat en draait. Run daarna `terraform plan` (verwacht **No changes**).  
**Inleveren**: korte uitleg (3–5 zinnen) + screenshot van de tweede `plan`.

## Opdracht 2 — Schalen met `replicas`
**Doel**: Desired state aanpassen en idempotency checken.
1. Zet in `dev/terraform.tfvars` `replicas = 2`. (Laat overige waarden gelijk.)
2. Run: `terraform plan` → bekijk de voorgestelde wijzigingen.
3. `terraform apply -auto-approve` en controleer dat er nu 2 VMs zijn.
4. Run nogmaals `terraform plan` → **No changes**.  
**Inleveren**: plan-diff + korte reflectie.

## Opdracht 3 — Omgevingen: dev vs prod
**Doel**: Zelfde module, andere parameters.
1. Ga naar `environments/prod`, kopieer het voorbeeld tfvars, pas naam-prefix en resources aan (bijv. `replicas=2`, `memsize=2048`). 
2. `terraform init/plan/apply` (prod). Let op naamgeving en resource-verschil t.o.v. dev.
3. Push naar je eigen fork en documenteer in de README van je fork de verschillen dev/prod.  
**Inleveren**: link naar fork + screenshot van prod-VMs.

## Opdracht 4 — Drift herstellen
**Doel**: Drift detecteren en desired state terugzetten.
1. **Verwijder handmatig** één dev-VM via de ESXi UI (bijv. `devvm-01`). *(Niet uit Terraform state verwijderen.)*
2. Run `terraform plan` in `environments/dev` → beschrijf wat Terraform wil doen.
3. Run `terraform apply` → bevestig dat de VM is teruggezet.  
**Inleveren**: plan-samenvatting + korte uitleg.

## Opdracht 5 (optioneel) — Cloud-init testen
**Doel**: `userdata` en SSH key injectie verifiëren.
1. Zorg dat je `public_key` en `ssh_username` gevuld zijn.
2. Na boot: open de VM-console in ESXi, verifieer dat de user bestaat en (indien netwerk/DHCP beschikbaar) login via SSH.
3. Maak een `README` sectie in je fork met jouw bevindingen.  
**Inleveren**: korte notities/screenshot.
