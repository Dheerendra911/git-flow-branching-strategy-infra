rgs = {
  "qa-rg" = {
    name     = "qa-rg"
    location = "centralindia"
  }
}

vnets = {
  "qa-vnet" = {
    name                = "qa-vnet"
    location            = "centralindia"
    resource_group_name = "qa-rg"
    address_space       = ["10.2.0.0/16"]
  }
}

subnets = {
  "qa-subnet" = {
    name                 = "qa-subnet"
    resource_group_name  = "qa-rg"
    virtual_network_name = "qa-vnet"
    address_prefixes     = ["10.2.1.0/24"]
  }
}

nsgs = {
  "qa-nsg" = {
    name                = "qa-nsg"
    location            = "centralindia"
    resource_group_name = "qa-rg"
    subnet_key          = "qa-subnet"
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
  "qa-vm" = {
    name                = "qa-vm"
    location            = "centralindia"
    resource_group_name = "qa-rg"
    size                = "Standard_B1s"
    admin_username      = "azureuser"
    subnet_key          = "qa-subnet"
  }
}

admin_password = "REPLACE_WITH_SECURE_PASSWORD"
