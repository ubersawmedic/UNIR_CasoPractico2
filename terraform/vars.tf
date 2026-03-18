variable "resource_group_name" {
    type = string
    description = "Nombre del grupo de recursos"
    default = "devops_testing"
}

variable "location_name" {
    type = string
    description = "Región de Azure donde crearemos la infraestructura"
    default = "uksouth" 
}

variable "network_name" {
    type = string
    description = "Nombre del recurso de la red"
    default = "vnet1"
}

variable "subnet_name" {
    type = string
    description = "Nombre del recurso de la subred"
    default = "subnet1"
}

variable "sgroup_name" {
    type = string
    description = "Nombre para el grupo de seguredad"
    default = "sgroup1"
}

variable "publicip_name" {
    type = string
    description = "Nombre para la ip publica"
    default = "publicip1"
}


variable "public_key_path" {
    type = string
    description = "Ruta para la clave pública de acceso a las instancias"
    default = "~/.ssh/act2.pub"
}

variable "ssh_user" {
    type = string
    description = "Usuario para hacer ssh"
    default = "uber"
}