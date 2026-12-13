terraform {
  required_version = ">= 1.9.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

variable "org_prefix" {
  description = "Organization prefix for Management Groups and Policies."
  type        = string
  default     = "ent"
}

variable "allowed_locations" {
  description = "Approved Azure regions for resource deployment."
  type        = list(string)
  default     = ["centralindia", "southindia"]
}

variable "allowed_vm_skus" {
  description = "Approved cost-controlled VM SKUs."
  type        = list(string)
  default     = ["Standard_B2ms", "Standard_D2s_v5", "Standard_D4s_v5", "Standard_E4ds_v5"]
}

variable "mandatory_tags" {
  description = "Required governance tags on all resource groups."
  type        = list(string)
  default     = ["CostCenter", "Owner", "Environment", "DataClassification"]
}
