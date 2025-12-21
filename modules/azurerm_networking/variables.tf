variable "networks" {
  description = "Map of VNets with optional subnets"
  
  type = map(object({
    vnet_name       = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
    dns_servers         = optional(list(string))
    tags                = optional(map(string))
    
    # Subnet is optional; default empty map to avoid null for_each
    subnet = optional(map(object({
      name             = string
      address_prefixes = list(string)
    })), {})
  }))
}
