variable "mssql_server_dns_aliases" {
  description = <<EOT
Map of mssql_server_dns_aliases, attributes below
Required:
    - mssql_server_id
    - name
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    mssql_server_id = string
    name            = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.mssql_server_dns_aliases : (
        can(regex("^[0-9a-z][-0-9a-z]{0,127}[0-9a-z]$", v.name))
      )
    ])
    error_message = "Server DNS Alias name cannot be empty or null. It can only be made up of lowercase letters 'a'-'z', the numbers 0-9 and the hyphen. The hyphen may not lead or trail in the name"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

