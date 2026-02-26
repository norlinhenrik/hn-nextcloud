provider "openstack" {
  auth_url    = var.auth_url
  tenant_name = var.tenant_name
  username    = var.username
  password    = var.password
  region      = var.region
}

resource "openstack_compute_instance_v2" "nextcloud" {
  name            = "nextcloud01"
  image_name      = var.image_name   # Ubuntu 22.04
  flavor_name     = var.flavor_name
  key_pair        = var.key_pair
  security_groups = ["default"]

  network {
    name = var.network_name
  }

  block_device {
    uuid                  = var.volume_image
    source_type           = "image"
    destination_type      = "volume"
    volume_size           = var.volume_size
    delete_on_termination = true
  }

  # Valgfritt: cloud-init script (kan opprette ubuntu bruker)
  user_data = file("${path.module}/../cloud-init/nextcloud-user-data.yaml")
}

output "nextcloud_ip" {
  value = openstack_compute_instance_v2.nextcloud.access_ip_v4
}
