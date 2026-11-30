# terraform providers define ::

terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "~>4.61.0"
    } 
  }
  
  required_version = ">=1.14.5"

}

provider "azurerm" {
   features {

   }
  # Configuration options
}


module "vnet-block" {
  source = "../vnet-modules"
  nsg-name = var.nsg-name
  vnet-name = var.vnet-name
  vnet-ip = var.vnet-ip
  subnet-name = var.subnet-name
  subnet-ip = var.subnet-ip
  environment-name = var.environment-name
}





