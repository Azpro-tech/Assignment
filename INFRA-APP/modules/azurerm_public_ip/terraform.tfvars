public_ips = {
  app1 = {
    name                = "todoapp-pip1"
    resource_group_name = "azim-rg"
    location            = "eastus"
    allocation_method   = "Static"
    zones               = ["1", "2"]
    domain_name_label   = "app1-dns"
    tags = {
      app = "frontend"
      env = "prod"
    }
  }

  app2 = {
    name                = "todoapp-pip2"
    resource_group_name = "azim-rg"
    location            = "westeurope"
    allocation_method   = "Dynamic"
    sku                 = "Basic"
    ip_version          = "IPv4"
    tags = {
      app = "backend"
      env = "staging"
    }
  }
}
