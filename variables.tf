variable "storage_queue_lookup" {
  description = <<EOT
Map of storage_queue_lookup, attributes below
Required:
    - name
    - storage_account_id
Optional:
    - metadata
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name               = string
    storage_account_id = string
    metadata           = optional(map(string))
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

