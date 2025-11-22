module "cdn_ws" {
  source = "./modules/cdn"

  name = local.name
  dns  = local.dns
  certificate_arns = {
    media   = module.media_acm_genomicsengland.cloudfront_cert
    statics = module.static_acm_genomicsengland.cloudfront_cert
  }

  backup_tags = local.backup_tags

  providers = {
    aws           = aws
    aws.dns       = aws.dns
    aws.us_east_1 = aws.us_east_1
  }
}

module "media_policy_ws" {
  source           = "./modules/cdn_policy_ws"
  bucket           = module.cdn_ws.buckets.media
  service_role     = module.services.ecs_task_iam_role
  distribution_arn = module.cdn_ws.distribution.media
}

module "statics_policy_ws" {
  source           = "./modules/cdn_policy_ws"
  bucket           = module.cdn_ws.buckets.statics
  service_role     = module.services.ecs_task_iam_role
  distribution_arn = module.cdn_ws.distribution.static
}

module "cloudflare" {
  source   = "./modules/cdn_cloudflare"
  env_name = var.env_name
  providers = {
    aws.secrets = aws.secrets
  }
}
