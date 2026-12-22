# SageMaker Studio

This Terraform configuration creates an IAM-authenticated SageMaker Studio
domain, an initial user profile, and an execution role. It uses an existing VPC
and private subnets; it does not create networking resources.

## Requirements

- Terraform 1.5 or later
- AWS provider 5.x
- AWS credentials with permissions to manage SageMaker domains and user
  profiles, IAM roles and policy attachments
- A VPC and at least two private subnets in the selected AWS region

For `VpcOnly` network access, make sure the subnets have the required outbound
connectivity to SageMaker and other AWS services, using NAT or suitable VPC
endpoints.

## Deploy

From this directory, copy `terraform.tfvars.example` to `terraform.tfvars`,
replace the example VPC and subnet IDs, and set the desired names. Then run:

```sh
terraform init
terraform plan
terraform apply
```

The execution role is attached to the AWS-managed `AmazonSageMakerFullAccess`
policy to provide a working starter configuration. Review and reduce its
permissions before using this setup in production. SageMaker Studio domain
storage and any launched Studio applications may incur AWS charges.
