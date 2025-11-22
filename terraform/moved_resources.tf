# Terraform refactoring

# PANELAPP-3688
moved {
  from = module.cdn_ws.aws_cloudfront_response_headers_policy.security
  to   = module.cdn_ws.aws_cloudfront_response_headers_policy.security["basic"]
}
moved {
  from = module.cdn_ws.aws_cloudfront_response_headers_policy.cors_preflight
  to   = module.cdn_ws.aws_cloudfront_response_headers_policy.security["static"]
}

# PANELAPP-3753
moved {
  from = module.datadog-integration[0].module.datadog-integration
  to   = module.datadog-integration-default-ws[0]
}
