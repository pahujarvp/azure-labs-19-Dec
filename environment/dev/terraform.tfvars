
parentrg = {
  devnetopsrg = {
    name     = "rg-nextops"
    location = "southindia"
  }
  prodnextopsrg = {
    name     = "rg-dev-nextops"
    location = "centralindia"
  }

}

parentvnet = {
  nextopsvnet = {
    name          = "vnet-nextops"
    org_key       = "devnetopsrg"
    address_space = ["30.0.0.0/16"]
  }
}

parentsnet = {
  snetfrontend = {
    name             = "snet-nextops-front"
    ovnet_key        = "nextopsvnet"
    address_prefixes = ["30.0.1.0/24"]
  }
}

parentvmnic = {
  vmnicfrontend = {
    name                          = "frontend-nic"
    ovnet_key                     = "nextopsvnet"
    osnet_key                     = "snetfrontend"
    ip_config_name                = "internal"
    private_ip_address_allocation = "Dynamic"
  }
}