output "enabled" {
  description = "Whether the module is enabled."
  value       = local.enabled
}

output "id" {
  description = "The id of the Route53 hosted zone."
  value       = try(aws_route53_zone.this[0].id, null)
}

output "zone_id" {
  description = "The hosted zone id of the Route53 zone."
  value       = try(aws_route53_zone.this[0].zone_id, null)
}

output "arn" {
  description = "The ARN of the Route53 hosted zone."
  value       = try(aws_route53_zone.this[0].arn, null)
}

output "name" {
  description = "The DNS name of the Route53 hosted zone."
  value       = try(aws_route53_zone.this[0].name, null)
}

output "name_servers" {
  description = "List of name servers for the Route53 hosted zone."
  value       = try(aws_route53_zone.this[0].name_servers, null)
}
