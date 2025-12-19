resource "azurerm_resource_group" "rg" {
    for_each = var.rgs
    name = each.value.name
    location = each.value.location
  
}
resource "azurerm_virtual_network" "pvnet" {
  for_each            = var.pvnet
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  address_space       = ["10.0.0.0/16"]
}

resource "azurerm_subnet" "psubnet" {
  for_each = var.psubnet

  name                 = each.value.name
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = azurerm_virtual_network.pvnet[each.value.vnet_key].name
  address_prefixes     = each.value.address_prefixes
}
resource "azurerm_network_interface" "pnic" {
    for_each = var.pnic
    depends_on = [
    azurerm_virtual_network.pvnet,
    azurerm_subnet.psubnet
  ]
    name = each.value.name
    location = each.value.location
    resource_group_name = each.value.resource_group_name
    ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = azurerm_subnet.psubnet[each.value.subnet_key].id

    private_ip_address_allocation = "Dynamic"
  }
}
resource "azurerm_linux_virtual_machine" "pvm" {
  for_each = var.pvirtualmachine
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  size                = each.value.size
  admin_username      = "adminuser"
  network_interface_ids = [
    azurerm_network_interface.pnic[each.value.nic_key].id,
  ]

  admin_ssh_key {
    username   = "adminuser"
    public_key = file("C:/Users/piyus/.ssh/id_rsa.pub") 
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}

    

  


 