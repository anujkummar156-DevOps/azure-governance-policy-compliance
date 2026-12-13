variable "management_group_id" {
  type = string
}

resource "azurerm_policy_definition" "require_tag_on_rg" {
  name                = "deny-rg-missing-mandatory-tag"
  policy_type         = "Custom"
  mode                = "All"
  display_name        = "Require mandatory governance tag on Resource Groups"
  description         = "Denies creation or update of a Resource Group if the specified tag key is missing."
  management_group_id = var.management_group_id

  metadata = jsonencode({
    category = "Tags"
    version  = "1.0.0"
  })

  parameters = jsonencode({
    tagName = {
      type = "String"
      metadata = {
        displayName = "Mandatory Tag Name"
      }
    }
  })

  policy_rule = jsonencode({
    if = {
      allOf = [
        {
          field  = "type"
          equals = "Microsoft.Resources/subscriptions/resourceGroups"
        },
        {
          field  = "[concat('tags[', parameters('tagName'), ']')]"
          exists = "false"
        }
      ]
    }
    then = {
      effect = "deny"
    }
  })
}

output "policy_id" {
  value = azurerm_policy_definition.require_tag_on_rg.id
}
