data "azurerm_client_config" "current" {}

resource "azurerm_resource_group" "dfc" {
  location = var.rg_location
  name     = var.rg_name
}

resource "azurerm_security_center_automation" "continousexport" {
  location            = azurerm_resource_group.dfc.location
  name                = var.azurerm_security_center_automation_name
  resource_group_name = azurerm_resource_group.dfc.name
  scopes              = ["/subscriptions/${data.azurerm_client_config.current.subscription_id}"]
  action {
    resource_id       = var.eventhubid
    type              = "eventhub"
    connection_string = var.authorization_rule_connection_string
  }
  source {
    event_source = "Assessments"
    rule_set {
      rule {
        expected_value = "Microsoft.Security/assessments"
        operator       = "Contains"
        property_path  = "type"
        property_type  = "String"
      }
    }
  }
  source {
    event_source = "SubAssessments"
  }
  source {
    event_source = "Alerts"
    rule_set {
      rule {
        expected_value = "low"
        operator       = "Equals"
        property_path  = "Severity"
        property_type  = "String"
      }
    }
    rule_set {
      rule {
        expected_value = "medium"
        operator       = "Equals"
        property_path  = "Severity"
        property_type  = "String"
      }
    }
    rule_set {
      rule {
        expected_value = "high"
        operator       = "Equals"
        property_path  = "Severity"
        property_type  = "String"
      }
    }
    rule_set {
      rule {
        expected_value = "informational"
        operator       = "Equals"
        property_path  = "Severity"
        property_type  = "String"
      }
    }
  }
  source {
    event_source = "SecureScores"
  }
  source {
    event_source = "SecureScoreControls"
  }
  source {
    event_source = "RegulatoryComplianceAssessment"
  }
}

# AppServices
resource "azurerm_security_center_subscription_pricing" "mdc_app_services" {
  tier          = var.mdc_app_services ? "Standard" : "Free"
  resource_type = "AppServices"
}
# ContainerRegistry
resource "azurerm_security_center_subscription_pricing" "mdc_container_registry" {
  tier          = var.mdc_container_registry ? "Standard" : "Free"
  resource_type = "ContainerRegistry"
}
# KeyVaults
resource "azurerm_security_center_subscription_pricing" "mdc_key_vaults" {
  tier          = var.mdc_key_vaults ? "Standard" : "Free"
  resource_type = "KeyVaults"
}
# KubernetesService
resource "azurerm_security_center_subscription_pricing" "mdc_kubernetes_service" {
  tier          = var.mdc_kubernetes_service ? "Standard" : "Free"
  resource_type = "KubernetesService"
}
# SqlServers
resource "azurerm_security_center_subscription_pricing" "mdc_sql_servers" {
  tier          = var.mdc_sql_servers ? "Standard" : "Free"
  resource_type = "SqlServers"
}
# SqlServerVirtualMachines
resource "azurerm_security_center_subscription_pricing" "mdc_sql_server_virtual_machines" {
  tier          = var.mdc_sql_server_virtual_machines ? "Standard" : "Free"
  resource_type = "SqlServerVirtualMachines"
}
# StorageAccounts
resource "azurerm_security_center_subscription_pricing" "mdc_storage_accounts" {
  tier          = var.mdc_storage_accounts ? "Standard" : "Free"
  resource_type = "StorageAccounts"
}
# VirtualMachines
resource "azurerm_security_center_subscription_pricing" "mdc_virtual_machines" {
  tier          = var.mdc_virtual_machines ? "Standard" : "Free"
  resource_type = "VirtualMachines"
}
# Arm
resource "azurerm_security_center_subscription_pricing" "mdc_arm" {
  tier          = var.mdc_arm ? "Standard" : "Free"
  resource_type = "Arm"
}
# OpenSourceRelationalDatabases
resource "azurerm_security_center_subscription_pricing" "mdc_open_source_relational_databases" {
  tier          = var.mdc_open_source_relational_databases ? "Standard" : "Free"
  resource_type = "OpenSourceRelationalDatabases"
}
# Containers
resource "azurerm_security_center_subscription_pricing" "mdc_containers" {
  tier          = var.mdc_containers ? "Standard" : "Free"
  resource_type = "Containers"
}
# Dns
resource "azurerm_security_center_subscription_pricing" "mdc_dns" {
  tier          = var.mdc_dns ? "Standard" : "Free"
  resource_type = "Dns"
}
# Dns
resource "azurerm_security_center_subscription_pricing" "mdc_cosmosdbs" {
  tier          = var.mdc_cosmosdbs ? "Standard" : "Free"
  resource_type = "CosmosDbs"
}