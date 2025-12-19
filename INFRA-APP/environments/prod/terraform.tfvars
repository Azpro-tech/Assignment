rgs = {
  rg1 = {
    name       = "azim-rg"
    location   = "centralindia"
    managed_by = "Terraform"
    tags = {
      env = "dev"
    }
  }
}

container_registries = {
  c1 = {
    name                = "azcontainer"
    resource_group_name = "azim-rg"
    location            = "centralindia"
    sku                 = "Standard"
    admin_enabled       = true
  }
}

key_vaults = {
  k1 = {
    name                        = "safehouse049"
    location                    = "centralindia"
    resource_group_name         = "azim-rg"
    enabled_for_disk_encryption = true
    tenant_id                   = "a2bc0e0c-ebb5-41c7-b7a3-b7f8b99cb470"
    soft_delete_retention_days  = 7
    purge_protection_enabled    = true
    sku_name                    = "standard"
    access_policies = {
      a1 = {
        tenant_id = "a2bc0e0c-ebb5-41c7-b7a3-b7f8b99cb470"
        object_id = "5b342a98-694e-4d9b-9470-ae3091059a47"

        key_permissions     = ["Get"]
        secret_permissions  = ["Get"]
        storage_permissions = ["Get"]
      }
    }
  }
}
