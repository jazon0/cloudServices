# cloudServices
Project from Module Cloud Services

1. terraform state backend on s3
- get clouds.yaml from openstack>API-ACCESS>Download OpenStack RC File
- in terraform/backend `terraform init`, `terraform apply` `bash ./terraform/backend/aws_setup_skript.sh` 
- copy the `backend.tf` from `terraform/backend/backend.tf.tocopy`  in any terraform project necessary
