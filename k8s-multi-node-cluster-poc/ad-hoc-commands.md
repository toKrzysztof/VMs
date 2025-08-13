1. Init terraform, install providers
```terraform init```
2. See planned terraform changes
```terraform plan -var-file="secrets.tfvars"```
3. Apply terraform config
```terraform apply -var-file="secrets.tfvars"```
4. Destroy terraform-managed resources
```terraform destroy -var-file="secrets.tfvars"```
5. Inspect docker repos configured on all hosts
```ansible all -i ansible-hosts.txt -m shell -a "cat /etc/apt/sources.list.d/*docker* || echo 'No Docker repo files found'" --become -u ubuntu```
6. List docker repos and gpg keys
```ansible all -i ansible-hosts.txt -m shell -a "ls -la /etc/apt/sources.list.d/ /etc/apt/keyrings/ /etc/apt/trusted.gpg.d/ | grep -i docker || echo 'No Docker files found'" --become -u ubuntu```
7. Remove docker repos configured on all hosts
```ansible all -i ansible-hosts.txt -m shell -a "rm -f /etc/apt/sources.list.d/docker*; apt update" --become -u ubuntu```
8. Remove docker repo gpg keys configured on all hosts
```ansible all -i ansible-hosts.txt -m shell -a "rm -f /etc/apt/keyrings/docker.*; rm -f /etc/apt/trusted.gpg.d/docker*; apt update" --become -u ubuntu```
9. Inspect kube_server containerd config (as an example for a different host group ad-hoc command)
```ansible kube_server -i ansible-hosts.txt -m shell -a "cat /etc/containerd/config.toml" --become -u ubuntu```
10. Run an ansible playbook
```ansible-playbook -i ansible-hosts.txt <file-name>```
11. Create an SSH tunnel from local port 8001 to 127.0.0.1:8001 on host 192.168.1.91, user ubuntu (as an example)
```ssh -L 8001:127.0.0.1:8001 ubuntu@192.168.1.91```
12. Setup kubernetes proxy on 127.0.0.1:8001
```kubectl proxy```
13. Create k8s token scoped to kubernetes-dashborad namespace for admin-user   
```kubectl -n kubernetes-dashboard create token admin-user```
14. Apply k8s resource
```kubectl apply -f <file-name>```
15. Remove SSH host key entry (useful when destroying and bootstraping VMs with non-changing IP adress often)
```ssh-keygen -f '<path-to-known_hosts>' -R '<ip_address>'```
e.g.
```ssh-keygen -f '/home/krzychu/.ssh/known_hosts' -R '192.168.1.93'```
16. SSH to a remote host, e.g. ubuntu@192.168.1.91
```ssh ubuntu@192.168.1.91```