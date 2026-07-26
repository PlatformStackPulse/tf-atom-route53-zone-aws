# -----------------------------------------------------------------------------
# tf-atom-route53-zone-aws
#
# Single-resource atom: one aws_route53_zone, gated by the standard `enabled`
# flag from context.tf. The zone name must be a valid DNS domain and so is
# taken from an explicit variable rather than the tf-label id.
# -----------------------------------------------------------------------------

resource "aws_route53_zone" "this" {
  count = local.enabled ? 1 : 0

  name          = var.zone_name
  comment       = var.comment
  force_destroy = var.force_destroy

  tags = local.tags
}
