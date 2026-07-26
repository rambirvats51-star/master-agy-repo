RGS = {
  RG1 = {
    name     = "ram-rg-11-dev"
    location = "EAST US"
  }
}

VNETS = {
  VNET1 = {
    name                = "ram-vnet-1-dev"
    location            = "EAST US"
    resource_group_name = "ram-rg-11-dev"
    address_space       = ["10.44.0.0/16"]
  }
}

SNETS = {
  SNET1 = {
    name                 = "subnet1-dev"
    resource_group_name  = "ram-rg-11-dev"
    virtual_network_name = "ram-vnet-1-dev"
    address_prefixes     = ["10.44.44.0/24"]
  }

  SNET2 = {
    name                 = "subnet2-dev"
    resource_group_name  = "ram-rg-11-dev"
    virtual_network_name = "ram-vnet-1-dev"
    address_prefixes     = ["10.44.45.0/24"]
  }

  BastionSubnet = {
    name                 = "AzureBastionSubnet"
    resource_group_name  = "ram-rg-11-dev"
    virtual_network_name = "ram-vnet-1-dev"
    address_prefixes     = ["10.44.100.0/26"]
  }
}

pips = {
  pip1 = {
    name                = "frontend_vm_pip-dev"
    location            = "EAST US"
    resource_group_name = "ram-rg-11-dev"
    allocation_method   = "Static"
  }

  lb_pip1 = {
    name                = "lb-pip-dev"
    location            = "EAST US"
    resource_group_name = "ram-rg-11-dev"
    allocation_method   = "Static"
  }
}

VMS = {
  vm11 = {
    nic_name             = "nic-linux-vm1-dev"
    subnet_name          = "subnet1-dev"
    virtual_network_name = "ram-vnet-1-dev"
    pip_name             = "frontend_vm_pip-dev"
    location             = "EAST US"
    resource_group_name  = "ram-rg-11-dev"

    vm_name      = "linux-vm-1-dev"
    vm_size      = "Standard_DC1s_v3"
    os_disk_name = "osdisk-vm11-dev-v2"

    image = {
      publisher = "Canonical"
      offer     = "ubuntu-24_04-lts"
      sku       = "server"
      version   = "latest"
    }

    os = {
      computer_name  = "hostname11-dev"
      admin_username = "testadmin"
      admin_password = "Password112134!"
    }
  }

  vm21 = {
    nic_name             = "nic-linux-vm2-dev"
    subnet_name          = "subnet2-dev"
    virtual_network_name = "ram-vnet-1-dev"
    location             = "EAST US"
    resource_group_name  = "ram-rg-11-dev"

    vm_name      = "linux-vm-2-dev"
    vm_size      = "Standard_DC1s_v3"
    os_disk_name = "osdisk-vm21-dev-v2"

    image = {
      publisher = "Canonical"
      offer     = "ubuntu-24_04-lts"
      sku       = "server"
      version   = "latest"
    }

    os = {
      computer_name  = "hostname21-dev"
      admin_username = "testadmin"
      admin_password = "Password112134!"
    }
  }
}


BASTIONS = {
  bastion1 = {
    bastion_name         = "bastion-dev"
    location             = "EAST US"
    resource_group_name  = "ram-rg-11-dev"
    virtual_network_name = "ram-vnet-1-dev"
    subnet_name          = "AzureBastionSubnet"
    public_ip_name       = "pip-bastion-dev"
  }
}

LBS = {
  lb1 = {
    lb_name             = "app-lb-dev"
    location            = "EAST US"
    resource_group_name = "ram-rg-11-dev"
    pip_name            = "lb-pip-dev"
    sku                 = "Standard"
    frontend_ip_name    = "LoadBalancerFrontend"
    backend_pool_name   = "AppBackendPool"
    probe_name          = "http-health-probe"
    probe_port          = 80
    probe_protocol      = "Tcp"
    rule_name           = "HTTPRule"
    rule_protocol       = "Tcp"
    frontend_port       = 80
    backend_port        = 80
    backend_nics        = ["nic-linux-vm1-dev", "nic-linux-vm2-dev"]
  }
}

NSGS = {
  nsg1 = {
    name                = "ram-nsg-1-dev"
    location            = "EAST US"
    resource_group_name = "ram-rg-11-dev"
    security_rules = [
      {
        name                       = "AllowSSH"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      },
      {
        name                       = "AllowHTTP"
        priority                   = 200
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    ]
  }
}

PEERS = {}