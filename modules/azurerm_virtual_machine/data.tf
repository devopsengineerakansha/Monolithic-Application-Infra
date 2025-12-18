data "azurerm_subnet" "subnet" {
    for_each = var.vms
  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.resource_group_name
}



data "azurerm_key_vault" "keyvault" {
  name                = "sanjay1-dev-todoapp"
  resource_group_name = "rg-rachna"
}

data "azurerm_key_vault_secret" "username" {
  name         = "Username"
  key_vault_id = data.azurerm_key_vault.keyvault.id
}

data "azurerm_key_vault_secret" "password" {
  name         = "Password"
  key_vault_id = data.azurerm_key_vault.keyvault.id
}

