variable "management_group_id" {
  type = string
}

resource "azurerm_policy_definition" "deny_public_ip_nic" {
  name                = "deny-nic-public-ip-corp"
  policy_type         = "Custom"
  mode                = "Indexed"
  display_name        = "Deny Public IP assignment on Corp Network Interfaces"
  description         = "Prevents direct Public IP exposure on virtual machine NICs in Corp landing zones."
  management_group_id = var.management_group_id

  metadata = jsonencode({
    category = "Network"
    version  = "1.0.0"
  })

  policy_rule = jsonencode({
    if = {
      allOf = [
        {
          field  = "type"
          equals = "Microsoft.Network/networkInterfaces"
        },
        {
          field   = "Microsoft.Network/networkInterfaces/ipconfigurations[*].publicIpAddress.id"
          notLike = ""
        }
      ]
    }
    then = {
      effect = "deny"
    }
  })
}

output "deny_public_ip_policy_id" {
  value = azurerm_policy_definition.deny_public_ip_nic.id
}
