terraform {
  required_providers {
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = ">= 1.46.0"
    }
  }
}

locals {
  cloud_config = yamldecode(file("${path.module}/clouds.yaml"))["clouds"]["openstack"]
}

provider "openstack" {
  cloud = "openstack"

  endpoint_overrides = {
    identity = local.cloud_config.auth.auth_url
  }
}

resource "openstack_objectstorage_container_v1" "backend" {
  name          = "terraform-state"
  force_destroy = false

  lifecycle {
    prevent_destroy = true
  }
}

resource "openstack_identity_ec2_credential_v3" "s3" {}

output "s3" {
  value     = openstack_identity_ec2_credential_v3.s3
  sensitive = true
}
