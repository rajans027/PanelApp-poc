module "datadog" {
  source = "./modules/datadog"

  application_version = var.image_tag
  ecs_services        = module.services.services
  env_name            = var.env_name
  #FIXME: split into two monitors, one for aws.gel.ac and one for genomicsengland.co.uk
  cdn_alias        = local.is_default_ws ? "${local.dns.app.external}.${local.dns.zone.external}" : "${local.dns.app.internal}.${local.dns.zone.internal}"
  media_cdn_alias  = "${local.dns.media.external}.${local.dns.zone.external}"
  static_cdn_alias = "${local.dns.static.external}.${local.dns.zone.external}"
  tags             = local.datadog_tags
}

module "datadog-integration-default-ws" {
  source     = "git::https://gitlab.com/genomicsengland/opensource/terraform-modules/datadog-integration?ref=0b4c25c29e60af72b25a86102e04e5f03a9f2362" # commit hash of version: v3.0.1
  count      = local.is_default_ws_count
  account_id = data.aws_caller_identity.current.account_id
  region     = data.aws_region.current.region
  account_specific_datadog_namespace_rules = {
    application_elb        = true
    auto_scaling           = true
    certificatemanager     = true
    cloudfront             = true
    cloudwatch_logs        = true
    collect_custom_metrics = true
    ec2                    = true
    ecr                    = true
    ecs                    = true
    elb                    = true
    inspector              = true
    lambda                 = true
    rds                    = true
    route53                = true
    s3                     = true
    sns                    = true
    sqs                    = true
  }
}
