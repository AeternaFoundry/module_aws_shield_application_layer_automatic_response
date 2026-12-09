variable "shield_application_layer_automatic_responses" {
  description = <<EOT
Map of shield_application_layer_automatic_responses, attributes below
Required:
    - action
    - resource_arn
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    action       = string
    resource_arn = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
}

