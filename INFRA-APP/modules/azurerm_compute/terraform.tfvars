vms = {
  vm1 = {
    nic_name    = "nic-frontend-vm-01"
    location    = "centralindia"
    rg_name     = "azim-rg"
    vnet_name   = "todo-vnet"
    subnet_name = "frontend-subnet"
    pip_name    = "todoapp-pip1"
    vm_name     = "frontend-vm"
    size        = "Standard_F2"
    kv_name     = "safehouse049"
    source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }
  }
  vm2 = {
    nic_name    = "nic-frontend-vm-02"
    location    = "centralindia"
    rg_name     = "azim-rg"
    vnet_name   = "todo-vnet"
    subnet_name = "backend-subnet"
    pip_name    = "todoapp-pip2"
    vm_name     = "backend-vm"
    size        = "Standard_F2"

    source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }
  }
}
