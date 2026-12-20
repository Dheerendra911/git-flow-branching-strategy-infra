rgs = {
  "dev-rg" = {
    name     = "dev-rg"
    location = "centralindia"
  }
}

vnets = {
  "dev-vnet" = {
    name                = "dev-vnet"
    location            = "centralindia"
    resource_group_name = "dev-rg"
    address_space       = ["10.0.0.0/16"]
  }
}

subnets = {
  "dev-subnet" = {
    name                 = "dev-subnet"
    resource_group_name  = "dev-rg"
    virtual_network_name = "dev-vnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

nsgs = {
  "dev-nsg" = {
    name                = "dev-nsg"
    location            = "centralindia"
    resource_group_name = "dev-rg"
    subnet_key          = "dev-subnet"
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
  "dev-vm" = {
    name                = "dev-vm"
    location            = "centralindia"
    resource_group_name = "dev-rg"
    size                = "Standard_B1s"
    admin_username      = "azureuser"
    subnet_key          = "dev-subnet"
  }
}

admin_password = "REPLACE_WITH_SECURE_PASSWORD"