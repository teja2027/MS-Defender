variable "mdc_app_services" {
  description = "App Services Plan"
  default     = false
}

variable "mdc_container_registry" {
  description = "Container Registry Plan"
  default     = false
}

variable "mdc_key_vaults" {
  description = "Key Vaults Plan"
  default     = false
}

variable "mdc_kubernetes_service" {
  description = "Kubernetes Service Plan"
  default     = false
}

variable "mdc_sql_servers" {
  description = "Sql Servers Plan"
  default     = false
}

variable "mdc_sql_server_virtual_machines" {
  description = "Sql Server Virtual Machines Plan"
  default     = false
}

variable "mdc_storage_accounts" {
  description = "Storage Accounts Planx"
  default     = false
}
variable "mdc_virtual_machines" {
  description = "Virtual Machines Plan"
  default     = false
}

variable "mdc_arm" {
  description = "Arm Plan"
  default     = false
}

variable "mdc_open_source_relational_databases" {
  description = "OpenSource Relational Databases Plan"
  default     = false
}

variable "mdc_containers" {
  description = "Containers Plan"
  default     = false
}

variable "mdc_dns" {
  description = "Dns Plan"
  default     = false
}

variable "mdc_cosmosdbs" {
  description = "CosmosDbs Plan"
  default     = false
}

variable "rg_name" {
  description = "Resource group name"
  type = string
}

variable "eventhubid" {
  description = "Target Event Hub ID"
}

variable "authorization_rule_connection_string" {
  description = "EV Shared policy first connection string"
}

variable "rg_location" {
  description = "Resource group location"
  type = string
}

variable "azurerm_security_center_automation_name" {
  description = "Continuous export feature name"
  type = string
}

