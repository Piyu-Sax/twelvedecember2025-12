variable "rgs" {
  type = map(object({
    name     = string
    location = string

  }))

}
variable "pvnet" {
  type = map(object({
    name = string
    location = string
    resource_group_name = string

  }))
  
}
variable "psubnet" {
  type = map(object({
    resource_group_name = string
    vnet_key = string
    name = string
    address_prefixes = list(string)
  }))
  
  
}
 variable "pnic"{
  type = map(object({
    name = string
    location = string
    resource_group_name = string
    subnet_key         = string
 }))
 }
 
variable "pvirtualmachine" {
  type = map(object({
    name = string
    resource_group_name = string
    location = string
    size = string
    admin_username = string
    nic_key        = string
    


}))
  
}
