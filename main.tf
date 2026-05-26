resource "aws_route53_zone" "this" {
  count = module.this.enabled ? 1 : 0

  name    = var.zone_name
  comment = var.comment

  dynamic "vpc" {
    for_each = var.vpc_id != null ? [1] : []
    content {
      vpc_id = var.vpc_id
    }
  }

  force_destroy = var.force_destroy
  tags          = module.this.tags
}
