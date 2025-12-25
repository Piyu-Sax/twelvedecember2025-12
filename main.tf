module "azure_resource_group" {
    source = "../../module/azure_resource_group" 
       Dec = var.Dec
  
}
module "azurerm_virtual_network" {
    source = "../../module/azure_networking"
    Pvnet= var.Pvnet
    subnet = var.subnet
    depends_on = [ module.azure_resource_group ]
}
module "azurerm_network_interface" {
    source = "../../module/azure_ip"
    nic = var.nic
    depends_on = [ module.azurerm_virtual_network ]

}
module "azurerm_linux_virtual_machine" {
    source = "../../module/azure_virtual_machine"
    Pvm1 =  var.Pvm1
    depends_on = [ module.azurerm_network_interface ]
  
}




