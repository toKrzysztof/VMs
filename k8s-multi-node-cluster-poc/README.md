This is a PoC of a 3 node k8s deployment on proxmox VMs.

1. VMs are provisioned with Terraform
2. VMs use ubuntu-cloud-init template with preconfigured ubuntu cloud init 20.04 image
3. K8s cluster is configured with Ansible playbooks

Prerequsites:
1. Proxmox installed and running
2. Some storage setup for proxmox datacenter, e.g. the default local-lvm or local-zfs (i use my own setup LVM LG/LV that i created manually in my proxmox server's debian cli with RAID1 replication with mdadm)
3. User "tf" created in proxmox datacenter in the correct realm 
4. Api token created in proxmox datacenter with the "tf" user assigned and "Privilege separation" checkbox unchecked (makes the token inherit all the privileges of the assigned user)
5. Two "User Permissions" records created in proxmox datacenter:
- for path "/" and user "tf" with role "PVEVMAdmin"
- for path "/storage/lv_vm_storage_raid1" (my custom storage, default could be local-lvm or local-zfs and should work as well) and user "tf" with role "Administrator"
6. Create or own an SSH key

Sources:
https://austinsnerdythings.com/2021/08/30/how-to-create-a-proxmox-ubuntu-cloud-init-image/
https://austinsnerdythings.com/2021/09/01/how-to-deploy-vms-in-proxmox-with-terraform/
https://austinsnerdythings.com/2022/04/25/deploying-a-kubernetes-cluster-within-proxmox-using-ansible/


This PoC is my try on these tutorials with some modifications and updates, e.g. as of 2025-08-13:
- up to date telmate/proxmox terraform provider and updated resource declarations,
- updated playbooks:
  - up to date docker and kubernetes repositories, gpg repository keys and versions
  - updated kuberentes config
- no secrets stored in source control
- custom mdadm/RAID1/LVM storage for VMs
- list of all the useful ad-hoc commands
- added some comments

The version of Proxmox I am using as of making this PoC: 9.0.3

Room for improvement:
- security hardening using Least Privilege Access principle for k8s SA and Clusterrole, Proxmox permissions depending on the use case
- testing the playbooks more thoroughly and making them more idempotent
- fixing an issue with terraform disk resource declarations: right terraform sometimes mixes them up and swaps their configurations 


