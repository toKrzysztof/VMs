variable "ssh_key" {
  default = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQCvPAx3zBcj1QbMNGnFRvku8Chv1Q3HRpCci/R5TMQYz4MswImcJsXwbFd0fgMU53a4oK3LF+WtMYlY16E5vuIxhKBh2uKvWEv3AxbKoTwPSWovBwE+X/mtwiV4Q5hT8H44VP49dNme4moOLmtKY9dhvMs6Sh3adAIiJqvgS9fAekXa/j+1hsS+wDtaqcE9iMOYqbNCUpVkTTf7cZT6fQULH4aw4zGUvoxUzkayzmkn3Zse/1QGHWZTRPglZ87AU3NyEpSEy+sOtjkmcOmZpbsRMYp/1BNBuyHlmsb8Dqsu2kKu9EuhaL8Y2LjdrO++skjxR2yT7YaxmGpRvVUoa8MJS+3SXUwz1Fzdzo4EoAU9eW5Mm95sAH63MqEX5l2QNFy6IF0ACw/aQwJ5BHav5VVBANyH6nFQjbDQyY4eWIeBUsFNFM1dpKDqRT6TSn4KU36CfyHerIf+GcISIkUTpb6qsTjSHB8FULQzYpW9WrTj/sqbNm/5WFzOCS/+YHYBL/KdFoQXNNQHCHIeHFdLW8BRDJEvMwIXaZz4gG1ANK3oKh9xW710BZ7GwD1KsVhWGyoQvrUVFzhrmjSBALelmjoIh7At/0gVZ7muQdle/IbndzrfReeshTAahgfIxdcD7yqgsMbJk7ZZWJ66rU+yBsH+zOCDvf4CiILPH+0c9VNbwQ== krzychu@DESKTOP-B9UBMAU"
}
variable "proxmox_host" {
    default = "pve1"
}
variable "template_name" {
    default = "ubuntu-2004-cloudinit-template"
}