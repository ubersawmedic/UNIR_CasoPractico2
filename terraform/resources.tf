resource "azurerm_virtual_network" "vnet" {
    name                = var.network_name
    address_space       = ["10.0.0.0/16"]
    location            = azurerm_resource_group.rg.location
    resource_group_name = azurerm_resource_group.rg.name

    tags = {
        environment = "casopractico2"
    }
}

resource "azurerm_subnet" "subnet" {
    name                 = var.subnet_name
    resource_group_name  = azurerm_resource_group.rg.name
    virtual_network_name = azurerm_virtual_network.vnet.name
    address_prefixes     = ["10.0.2.0/24"]

    tags = {
        environment = "casopractico2"
    }
}

resource "azurerm_network_security_group" "sgroup" {
    name                = var.sgroup_name
    location            = azurerm_resource_group.rg.location
    resource_group_name = azurerm_resource_group.rg.name

    security_rule {
        name = "test"
        priority = 100
        direction = "Inbound"
        access = "Allow"
        protocol = "Tcp"
        source_port_range = "*"
        destination_port_range = "*"
        source_adress_prefix = "*"
        destination_address_prefix = "*"
    }

    tags = {
        environment = "casopractico2"
    }
}

resource "azurerm_public_ip" "publicip" {
    name                = var.publicip_name
    resource_group_name = azurerm_resource_group.rg.name
    location            = azurerm_resource_group.rg.location
    allocation_method   = "Dynamic"

    tags = {
        environment = "casopractico2"
    }
}

resource "azurerm_network_interface" "nic" {
    name                = "vnic"
    location            = azurerm_resource_group.rg.location
    resource_group_name = azurerm_resource_group.rg.name

    ip_configuration {
        name                          = "internal"
        subnet_id                     = azurerm_subnet.subnet.id
        private_ip_address_allocation = "Dynamic"

        public_ip_address_id          = azurerm_public_ip.publicip.id
    }

    tags = {
        environment = "casopractico2"
    }
}

resource "azurerm_network_interface_security_group_association" "sgroupassociation" {
    network_interface_id      = azurerm_network_interface.nic.id
    network_security_group_id = azurerm_network_security_group.sgroup.id

    tags = {
        environment = "casopractico2"
    }
}

resource "azurerm_linux_virtual_machine" "vm" {
    name                = "vm1"
    resource_group_name = azurerm_resource_group.rg.name
    location            = azurerm_resource_group.rg.location
    size                = "Standard_F2"
    admin_username      = "azureuser"
    network_interface_ids = [
        azurerm_network_interface.nic.id,
    ]

    admin_ssh_key {
        username   = "azureuser"
        public_key = file(var.public_key_path)
    }

    os_disk {
        caching              = "ReadWrite"
        storage_account_type = "Standard_LRS"
    }

    source_image_reference {
        publisher = "Canonical"
        offer     = "UbuntuServer"
        sku       = "16.04-LTS"
        version   = "latest"
    }

    tags = {
        environment = "casopractico2"
    }
}

resource "azurerm_container_registry" "acr" {
    name                = "acr1"
    resource_group_name = azurerm_resource_group.rg.name
    location            = azurerm_resource_group.rg.location
    sku                 = "Basic"
    admin_enabled       = true

    tags = {
        environment = "casopractico2"
    }
}

resource "azurerm_kubernetes_cluster" "aks" {
    name                = "aks1"
    resource_group_name = azurerm_resource_group.rg.name
    location            = azurerm_resource_group.rg.location
    dns_prefix = "aks1dns"

    default_node_pool {
        name       = "default"
        node_count = 1
        vm_size    = "sku_tierSstandard"
    }
}