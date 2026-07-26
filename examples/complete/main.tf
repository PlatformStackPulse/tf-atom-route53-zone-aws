# -----------------------------------------------------------------------------
# Complete example: tf-atom-route53-zone-aws
# -----------------------------------------------------------------------------

provider "aws" {
  region = "us-east-1"
}

module "route53_zone" {
  source = "../../"

  namespace   = "eg"
  environment = "use1"
  stage       = "app"
  name        = "public"

  zone_name = "example.com"
  comment   = "Public hosted zone for example.com"

  tags = {
    Team = "platform"
  }
}

output "name_servers" {
  description = "Name servers for the hosted zone."
  value       = module.route53_zone.name_servers
}
