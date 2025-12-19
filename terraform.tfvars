rgs = {
  rg1 = {
    name     = "tweleve"
    location = "southeastasia"
  }
  rg2 = {
    name = "tweleve1"
    location = "southeastasia"
  }
  rg3 = {
    name = "tweleve12"
    location = "southeastasia"
  }

}
  pvnet = {
    vnet1= {
   name = "tweleve-vnet"
   location ="east us"
   resource_group_name = "tweleve"
    }
   
}
  psubnet = {
    subnet1 = {
  name                 = "tweleve-subnet"
  resource_group_name  = "tweleve"
  vnet_key = "vnet1"
  address_prefixes     = ["10.0.1.0/24"]
    }
}
 pnic = {
  nic1 = {
  name                = "tweleve-nic"
  location            =  "east us"
  resource_group_name = "tweleve"
  subnet_key          = "subnet1"
}}

 pvirtualmachine = {
  vm1= {
  name                = "p-machine"
  resource_group_name = "tweleve"
  location            = "east us"
  size                = "Standard_DC1ds_v3"
  admin_username      = "adminuser"
  nic_key             = "nic1"
  
 }
 }


