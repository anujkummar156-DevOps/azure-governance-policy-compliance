variable "management_group_id" {
  type = string
}

variable "require_tag_policy_id" {
  type = string
}

variable "deny_public_ip_policy_id" {
  type = string
}

resource "azurerm_policy_set_definition" "enterprise_guardrails" {
  name                = "init-enterprise-guardrails-v1"
  policy_type         = "Custom"
  display_name        = "Enterprise Cloud Governance Baseline Initiative"
  description         = "Bundles tagging, region restriction, SKU governance, and zero-public-IP controls."
  management_group_id = var.management_group_id

  parameters = jsonencode({
    allowedLocations = {
      type = "Array"
    }
    allowedSkus = {
      type = "Array"
    }
    costCenterTag = {
      type    = "String"
      default = "CostCenter"
    }
  })

  # Built-in: Allowed locations
  policy_definition_reference {
    policy_definition_id = "/providers/Microsoft.Authorization/policyDefinitions/e56962a6-4747-49cd-b67b-bf8b01975c4c"
    reference_id         = "AllowedLocations"
    parameter_values = jsonencode({
      listOfAllowedLocations = { value = "[parameters('allowedLocations')]" }
    })
  }

  # Built-in: Allowed virtual machine size SKUs
  policy_definition_reference {
    policy_definition_id = "/providers/Microsoft.Authorization/policyDefinitions/cccc23c7-8427-4f53-ad12-b6a63eb452b3"
    reference_id         = "AllowedVMSkus"
    parameter_values = jsonencode({
      listOfAllowedSKUs = { value = "[parameters('allowedSkus')]" }
    })
  }

  # Custom: Mandatory Tag
  policy_definition_reference {
    policy_definition_id = var.require_tag_policy_id
    reference_id         = "RequireCostCenterTag"
    parameter_values = jsonencode({
      tagName = { value = "[parameters('costCenterTag')]" }
    })
  }

  # Custom: Deny Public IP
  policy_definition_reference {
    policy_definition_id = var.deny_public_ip_policy_id
    reference_id         = "DenyCorpPublicIP"
  }
}

output "initiative_id" {
  value = azurerm_policy_set_definition.enterprise_guardrails.id
}
