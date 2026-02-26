variable "auth_url" {}
variable "tenant_name" {}
variable "username" {}
variable "password" {}
variable "region" {}
variable "image_name" {}
variable "flavor_name" {}
variable "key_pair" {}
variable "network_name" {}
variable "volume_image" {}
variable "volume_size" {
  default = 20
}


auth_url     = "https://openstack.example.com:5000/v3"
tenant_name  = "your-tenant"
username     = "your-username"
password     = "your-password"
region       = "RegionOne"
image_name   = "Ubuntu 22.04"
flavor_name  = "m1.medium"
key_pair     = "mykey"
network_name = "private-net"
volume_image = "uuid-of-image"
volume_size  = 20
domain_name  = "nextcloud.example.com"