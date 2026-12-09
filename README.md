# tf-demo-web-legacy

Terraform **0.11** solution repo. Creates, through the in-house module `terraform-aws-demo-web` at `v1.0.0`:

- the shared web security group (`module.sg`)
- the **blue** EC2 instance (`module.web_blue`)
- an Elastic IP associated with blue

State: S3 bucket `tf-upgrade-demo-state-sunilp1986`, key `legacy/terraform.tfstate`, DynamoDB lock table `tf-upgrade-demo-locks`.

Run Terraform with `./tf.sh <version> <args>`. On 0.11, `init` needs `-verify-plugins=false`.

## Demo steps

1. Upgrade this repo to Terraform 1.17.x with the terraform-upgrade power, stage by stage. The security group stays; its state is upgraded in place. Pass: `plan` shows no changes for `module.sg`.
2. Hand the security group and Elastic IP over to `tf-demo-web-modern` (state only, no destroy).
3. Create the green instance from `tf-demo-web-modern`.
4. Cut over by switching `active_color` to `green` in the modern repo.
