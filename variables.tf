variable "macie2_invitation_accepters" {
  description = <<EOT
Map of macie2_invitation_accepters, attributes below
Required:
    - administrator_account_id
Optional:
    - region
    - timeouts (block):
        - create (optional)
EOT

  type = map(object({
    administrator_account_id = string
    region                   = optional(string)
    timeouts = optional(object({
      create = optional(string)
    }))
  }))
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

