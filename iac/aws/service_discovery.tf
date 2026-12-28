# Private DNS so the miner can reach the alerting webhook by name
# (alerting.<app_name>.local) regardless of which task/IP is currently
# running behind the scale-to-zero service (ecs.tf, step_functions.tf).
#
# The namespace's private hosted zone bills $0.50/month even when idle, so
# it is off in dev by default (var.enable_service_discovery). While it is
# off the miner cannot reach the alerting service: sweeps still run and
# write results, but each alert is logged as alert_webhook_failed.
locals {
  service_discovery_enabled = coalesce(var.enable_service_discovery, var.env != "dev")
}

resource "aws_service_discovery_private_dns_namespace" "internal" {
  count = local.service_discovery_enabled ? 1 : 0

  name = "${var.app_name}.local"
  vpc  = var.vpc_id
}

resource "aws_service_discovery_service" "alerting" {
  count = local.service_discovery_enabled ? 1 : 0

  name = "alerting"

  dns_config {
    namespace_id = aws_service_discovery_private_dns_namespace.internal[0].id

    dns_records {
      ttl  = 10
      type = "A"
    }

    routing_policy = "MULTIVALUE"
  }

  health_check_custom_config {
    failure_threshold = 1
  }
}
