terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.16.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "<your subscription id here>"
}

resource "azurerm_resource_group" "example" {
  name     = "RG2"
  location = "West Europe"
}

resource "azurerm_virtual_network" "example" {
  name                = "lab2-vNet" 
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name
}


resource "azurerm_subnet" "example" {
  name                 = "lab2-subnet"
  resource_group_name  = azurerm_resource_group.example.name
  virtual_network_name = azurerm_virtual_network.example.name
  address_prefixes      = ["10.0.1.0/24"]
}

# Other than line 12 - Do not edit above this line - The above code has been provided so that you may concentrate on building a VM and not be concerned with Provider, Resource Group or VNET at this time

resource "azurerm_network_interface" "example" {
  name                = "example-nic"
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.example.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_windows_virtual_machine" "example" {
  name                = "VM2"
  resource_group_name = azurerm_resource_group.example.name
  location            = azurerm_resource_group.example.location
   #size                = "Standard_F2"
    size                = "Standard_B2S"
    admin_username      = "TPadminuser"
  admin_password      = "TPP@$$w0rd1234"
  network_interface_ids = [
    azurerm_network_interface.example.id,
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }  
    source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
 #   sku       = "2022-Datacenter"
    sku       = "2016-Datacenter"
    version   = "latest"
  }

  tags = {
#     Lab-edit = "FirstChange"
    Lab-edit = "SecondChange"
  }
}
