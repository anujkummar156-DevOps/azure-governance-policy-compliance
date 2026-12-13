resource "azurerm_management_group" "org_root" {
  name         = "mg-${var.org_prefix}-root"
  display_name = "Enterprise Root"
}

resource "azurerm_management_group" "platform" {
  name                       = "mg-${var.org_prefix}-platform"
  display_name               = "Platform"
  parent_management_group_id = azurerm_management_group.org_root.id
}

resource "azurerm_management_group" "landing_zones" {
  name                       = "mg-${var.org_prefix}-landing-zones"
  display_name               = "Landing Zones"
  parent_management_group_id = azurerm_management_group.org_root.id
}

resource "azurerm_management_group" "corp" {
  name                       = "mg-${var.org_prefix}-corp"
  display_name               = "Corp Workloads"
  parent_management_group_id = azurerm_management_group.landing_zones.id
}

resource "azurerm_management_group" "online" {
  name                       = "mg-${var.org_prefix}-online"
  display_name               = "Online Workloads"
  parent_management_group_id = azurerm_management_group.landing_zones.id
}

resource "azurerm_management_group" "sandbox" {
  name                       = "mg-${var.org_prefix}-sandbox"
  display_name               = "Sandbox"
  parent_management_group_id = azurerm_management_group.org_root.id
}

output "root_mg_id" {
  value = azurerm_management_group.org_root.id
}

output "landing_zones_mg_id" {
  value = azurerm_management_group.landing_zones.id
}
