variable "key_vaults" {
  type = map(object({
    kv_name                = string
    location               = string
    resource_group_name    = string
    sku_name               = string
    enabled_for_disk_encryption = bool
    soft_delete_retention_days  = number
    purge_protection_enabled    = bool
  }))
}

variable "secrets" {
  type = map(object({
    secret_name  = string
    secret_value = string
    key_vault_key = string   # <-- points to key_vaults ka key
  }))
}
