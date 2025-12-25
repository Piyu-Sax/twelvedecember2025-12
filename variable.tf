variable "Dec" {
  type = map(object({
    name       = string
    location   = string
  }))
}
variable "Pvnet"{
    type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
    dns_servers         = list(string)
  })) 
    }
variable "subnet" {
    type = map(object({
      name = string
      resource_group_name = string
      virtual_network_name = string
      address_prefixes = list(string)
    }))
    
  }
  variable "nic" {
    type = map(object({
      name = string
      resource_group_name = string
      location = string
     ip_configuration = object({
      name                          = string
      subnet_id                     = string
      private_ip_address_allocation = string
    })}))
  }

  variable "Pvm1" {
  type = map(any)
}

  