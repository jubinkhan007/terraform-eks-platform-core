output "alb_controller_role_arn" {
  value = aws_iam_role.alb_controller.arn
}

output "external_dns_role_arn" {
  value = aws_iam_role.external_dns.arn
}

output "karpenter_role_arn" {
  value = aws_iam_role.karpenter.arn
}
