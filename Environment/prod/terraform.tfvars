rgs = {
  "prod-rg" = {
    name     = "prod-rg"
    location = "centralindia"
  }
}

vnets = {
  "prod-vnet" = {
    name                = "prod-vnet"
    location            = "centralindia"
    resource_group_name = "prod-rg"
    address_space       = ["10.1.0.0/16"]
  }
}

subnets = {
  "prod-subnet" = {
    name                 = "prod-subnet"
    resource_group_name  = "prod-rg"
    virtual_network_name = "prod-vnet"
    address_prefixes     = ["10.1.1.0/24"]
  }
}

nsgs = {
  "prod-nsg" = {
    name                = "prod-nsg"
    location            = "centralindia"
    resource_group_name = "prod-rg"
    subnet_key          = "prod-subnet"
    security_rules = {
      "ssh" = {
        name                       = "Allow-SSH"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    }
  }
}

vms = {
  "prod-vm" = {
    name                = "prod-vm"
    location            = "centralindia"
    resource_group_name = "prod-rg"
    size                = "Standard_B2s"
    admin_username      = "azureuser"
    subnet_key          = "prod-subnet"
  }
}

admin_password = "REPLACE_WITH_SECURE_PASSWORD"
