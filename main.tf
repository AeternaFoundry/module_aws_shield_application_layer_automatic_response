resource "aws_shield_application_layer_automatic_response" "shield_application_layer_automatic_responses" {
  for_each = var.shield_application_layer_automatic_responses

  action       = each.value.action
  resource_arn = each.value.resource_arn

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}

