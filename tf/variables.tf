variable "vault_address" {
  description = "Base address of Vault, without /v1."
  type        = string
}

variable "vault_token" {
  description = "Vault token used to list the tenant registry. Pass via TF_VAR_vault_token, never a committed file."
  type        = string
  sensitive   = true
}

variable "tenant_mount" {
  description = "kv-v2 mount holding the tenant registry."
  type        = string
  default     = "secret"
}

variable "user_id" {
  description = "ID of the user whose tenants this run deploys. Used as a Vault path segment, so only letters, digits, '-' and '_' are accepted."
  type        = string

  validation {
    condition     = can(regex("^[A-Za-z0-9_-]+$", var.user_id))
    error_message = "user_id must be non-empty and contain only letters, digits, '-' and '_'."
  }
}

variable "cluster_id" {
  description = "ID of the registered cluster this run deploys to. Only tenants stored under tenants/<user_id>/<cluster_id>/ are applied."
  type        = string

  validation {
    condition     = can(regex("^[A-Za-z0-9_-]+$", var.cluster_id))
    error_message = "cluster_id must be non-empty and contain only letters, digits, '-' and '_'."
  }
}

variable "tenant_prefix" {
  description = "Path under the mount, below which the platform writes <userId>/<clusterId>/<tenantId>."
  type        = string
  default     = "tenants"
}

variable "namespace_prefix" {
  description = "One namespace per tenant, named <prefix><projectId>."
  type        = string
  default     = "opentenant-"
}

variable "chart_values" {
  description = "Extra chart values applied to every tenant, merged after per-tenant defaultValues."
  type        = any
  default     = {}
}

variable "image_tag" {
  description = "Image tag deployed to every tenant. Empty keeps the chart default. Kept apart from chart_values so -var-file and TF_VAR_chart_values don't clobber each other."
  type        = string
  default     = ""
}

variable "secret_refresh_interval" {
  description = "How often ESO re-reads the tenant record from Vault."
  type        = string
  default     = "5m"
}

variable "cluster_secret_store_name" {
  description = "ClusterSecretStore with Vault credentials, installed once per cluster."
  type        = string
  default     = "vault-backend"
}