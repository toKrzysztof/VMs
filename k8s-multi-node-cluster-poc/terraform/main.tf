terraform {
  required_providers {
    proxmox = {
      source = "telmate/proxmox"
      version = "3.0.2-rc03"
    }
  }
}

provider "proxmox" {
  # url is the hostname (FQDN if you have one) for the proxmox host you'd like to connect to to issue the commands. my proxmox host is 'prox-1u'. Add /api2/json at the end for the API
  pm_api_url = "https://192.168.1.39:8006/api2/json"

  # api token id is in the form of: <username>@pam!<tokenId>
  pm_api_token_id = var.sc_pm_api_token_id

  # this is the full secret wrapped in quotes.
  pm_api_token_secret = var.sc_pm_api_token_secret

  # leave tls_insecure set to true unless you have your proxmox SSL certificate situation fully sorted out (if you do, you will know)
  pm_tls_insecure = true

  # WORKAROUND FOR "please provide also the following permissions that are missing: [VM.Monitor]" ERROR AS "VM.Monitor" WAS REPLACED WITH "Sys.Audit"
  pm_minimum_permission_check = false
}

# resource is formatted to be "[type]" "[entity_name]" so in this case
# we are looking to create a proxmox_vm_qemu entity named test_server
resource "proxmox_vm_qemu" "test_server" {
  count = 3 # just want 1 for now, setting to 0 will destroy VMS. If you want this, just use terraform destroy"
  name = "test-vm-${count.index + 1}" #count.index starts at 0, so + 1 means this VM will be named test-vm-1 in proxmox

  # this now reaches out to the vars file. I could've also used this var above in the pm_api_url setting but wanted to spell it out up there. target_node is different than api_url. target_node is which node hosts the template and thus also which node will host the new VM. it can be different than the host you use to communicate with the API. the variable contains the contents "prox-1u"
  target_node = var.proxmox_host

  # another variable with contents "ubuntu-2004-cloudinit-template"
  clone = var.template_name

  # basic VM settings here. agent refers to guest agent
  agent = 1
  os_type = "cloud-init"
  memory = 2048
  scsihw = "virtio-scsi-pci"
  bootdisk = "scsi0"

  cpu {
    # must be at least 2, because that's the minimum required by kubernetes to setup a cluster with kubeadm
    cores = 2
  }

  # without this, the bootstraping of terraform managed VMs doesn't work for me and gets stuck, the server doesn't boot up and the qemu guest agent never starts running
  disk {
    slot = "ide2"
    type = "cloudinit"
    storage = "lv_vm_storage_raid1"
  }

  disk {
    slot = "scsi0"
    # set disk size here. leave it small for testing because expanding the disk takes time.
    size = "10G"
    type = "disk"
    storage = "lv_vm_storage_raid1"
    iothread = false
  }

  # if you want two NICs, just copy this whole network section and duplicate it
  network {
    id = 0
    model = "virtio"
    bridge = "vmbr0"
  }
  
  # the ${count.index + 1} thing appends text to the end of the ip address
  # in this case, since we are only adding a single VM, the IP will
  # be 192.168.1.91 since count.index starts at 0. this is how you can create
  # multiple VMs and have an IP assigned to each (.91, .92, .93, etc.)

  ipconfig0 = "ip=192.168.1.9${count.index + 1}/24,gw=192.168.1.1"
  
  # sshkeys set using variables. the variable contains the text of the key.
  sshkeys = <<EOF
  ${var.ssh_key}
  EOF

  serial {
    id   = 0
    type = "socket"
  }
  vga {
    type = "serial0"
  }
}