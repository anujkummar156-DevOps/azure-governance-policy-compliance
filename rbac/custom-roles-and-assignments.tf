variable "root_management_group_id" {
  type = string
}

resource "azurerm_role_definition" "network_operator_custom" {
  name        = "Enterprise Network Operations Custom"
  scope       = var.root_management_group_id
  description = "Least-privilege role for inspecting VNet, Firewall, and Route Table state without IAM elevation."

  permissions {
    actions = [
      "Microsoft.Network/virtualNetworks/read",
      "Microsoft.Network/azureFirewalls/read",
      "Microsoft.Network/routeTables/*",
      "Microsoft.Network/networkWatchers/*",
      "Microsoft.Resources/subscriptions/resourceGroups/read"
    ]
    not_actions = [
      "Microsoft.Authorization/*/Delete",
      "Microsoft.Authorization/*/Write"
    ]
  }

  assignable_scopes = [
    var.root_management_group_id
  ]
}
