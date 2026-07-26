module "rg" {
  source = "../../resources/ResourceGroup"
  RG     = var.RGS
}

module "vnet" {
  depends_on = [module.rg]
  source     = "../../resources/VirtualNetwork"
  VNET       = var.VNETS
}

module "SUBNET" {
  depends_on = [module.vnet]
  source     = "../../resources/SubNet"
  SNET       = var.SNETS
}

module "pip" {
  depends_on = [module.rg]
  source     = "../../resources/public_ip"
  pip        = var.pips
}

module "nsg" {
  depends_on = [module.rg]
  source     = "../../resources/NetworkSecurityGroup"
  NSG        = var.NSGS
}

module "vm" {
  depends_on = [module.pip, module.SUBNET, module.nsg]
  source     = "../../resources/VirtualMachine"
  vm         = var.VMS
}

module "bastion" {
  depends_on = [module.rg, module.SUBNET]
  source     = "../../resources/Bastion"
  BASTIONS   = var.BASTIONS
}

module "load_balancer" {
  depends_on = [module.pip, module.vm]
  source     = "../../resources/LoadBalancer"
  LBS        = var.LBS
}

module "vnet_peering" {
  depends_on = [module.vnet]
  source     = "../../resources/VnetPeering"
  PEER       = var.PEERS
}

