module "management_groups" {
  source     = "../management-groups"
  org_prefix = "ent"
}

module "policy_tags" {
  source              = "../policy-definitions"
  management_group_id = module.management_groups.root_mg_id
}

module "initiatives" {
  source                   = "../initiatives"
  management_group_id      = module.management_groups.root_mg_id
  require_tag_policy_id    = module.policy_tags.policy_id
  deny_public_ip_policy_id = module.policy_tags.deny_public_ip_policy_id
}

resource "azurerm_management_group_policy_assignment" "landing_zones_baseline" {
  name                 = "assign-ent-guardrails"
  display_name         = "Enterprise Guardrails Baseline"
  management_group_id  = module.management_groups.landing_zones_mg_id
  policy_definition_id = module.initiatives.initiative_id
  enforce              = true
  location             = "centralindia"

  identity {
    type = "SystemAssigned"
  }

  parameters = jsonencode({
    allowedLocations = { value = ["centralindia", "southindia"] }
    allowedSkus      = { value = ["Standard_B2ms", "Standard_D2s_v5", "Standard_D4s_v5"] }
    costCenterTag    = { value = "CostCenter" }
  })
}
