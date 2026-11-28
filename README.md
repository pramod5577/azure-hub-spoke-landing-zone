# Enterprise Azure Hub-and-Spoke Landing Zone & Zero-Trust Storage

Modular Infrastructure-as-Code (Terraform) reference implementation for an enterprise Azure Landing Zone in **Central India**.

## Architecture Highlights
- **Hub-and-Spoke Network Topology (`modules/network`):** Isolates management subnets (`10.0.1.0/24`) in the Hub VNet from application workloads (`10.1.1.0/24`) and Private Endpoints (`10.1.2.0/24`) in the Spoke VNet via bidirectional non-transitive VNet peering and Zero-Trust NSGs.
- **Zero-Trust Private Storage (`modules/private_storage`):** Disables public network access (`public_network_access_enabled = false`) and routes Blob Storage traffic exclusively over a private IP using Azure Private Endpoints integrated with `privatelink.blob.core.windows.net` Private DNS Zones linked to both Hub and Spoke VNets.
- **Automated Cloud Governance (`modules/governance`):** Enforces mandatory `Environment` tagging at the resource group scope via Azure Policy and provisions a Recovery Services Vault with daily backup retention policies.

## Deployment
```bash
terraform init
terraform plan
terraform apply
terraform destroy



## Architecture Diagram
![Enterprise Azure Hub-and-Spoke Landing Zone Architecture](docs/architecture.png)

See [Live Deployment & Governance Verification Proof](docs/verification-proof.md).
