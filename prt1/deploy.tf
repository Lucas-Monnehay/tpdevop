terraform {
  required_providers {
    virtualbox = {
      source  = "terra-farm/virtualbox"
      version = "0.2.2-alpha.1"
    }
  }
}

variable "network_host_if" {
  description = "Name of the host network card"
  type        = string
  # Correction ici : on met juste la valeur entre guillemets
  default     = "RZ616 Wi-Fi 6E 160MHz" 
}

resource "virtualbox_vm" "debian_node" {
  count     = 1
  name      = "vm_tp_final"
  image     = "https://vagrantcloud.com/generic/boxes/debian11/versions/4.3.12/providers/virtualbox.box"
  cpus      = 2
  memory    = "4.0 gib"

  network_adapter {
    type           = "bridged"
    # Ici, on utilise la variable définie plus haut (var.network_host_if)
    # C'est plus propre et évite de refaire une erreur de frappe
    host_interface = var.network_host_if
  }
}

output "vm_ip" {
  value = virtualbox_vm.debian_node[0].network_adapter[0].ipv4_address
}