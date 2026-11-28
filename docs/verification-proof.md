# Live Deployment & Governance Verification Proof

Verified on Azure subscription (`Central India`) prior to teardown:

1. **Hub-to-Spoke VNet Peering (`peer-hub-to-spoke-app`):** `Connected` / `FullyInSync`
2. **Zero-Trust Storage (`stlandingzoneau579s`):** `PublicNetworkAccess = Disabled`
3. **Private DNS Resolution (`privatelink.blob.core.windows.net`):** Resolved storage endpoint to private IP `10.1.2.4` inside `snet-spoke-private-endpoints`
4. **Azure Policy Guardrail (`Require Environment Tag`):** Blocked creation of untagged VNet (`vnet-untagged-test`) with `RequestDisallowedByPolicy`
