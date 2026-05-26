output "enabled" {
  description = "Whether the module is enabled"
  value       = local.enabled
}

output "zone_id" {
  description = "ID of the hosted zone"
  value       = try(aws_route53_zone.this[0].zone_id, null)
}

output "name_servers" {
  description = "Name servers for the zone"
  value       = try(aws_route53_zone.this[0].name_servers, [])
}

output "arn" {
  description = "ARN of the hosted zone"
  value       = try(aws_route53_zone.this[0].arn, null)
}
