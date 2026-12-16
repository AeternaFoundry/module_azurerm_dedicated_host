variable "dedicated_hosts" {
  description = <<EOT
Map of dedicated_hosts, attributes below
Required:
    - dedicated_host_group_id
    - location
    - name
    - platform_fault_domain
    - sku_name
Optional:
    - auto_replace_on_failure
    - license_type
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    dedicated_host_group_id = string
    location                = string
    name                    = string
    platform_fault_domain   = number
    sku_name                = string
    auto_replace_on_failure = optional(bool)
    license_type            = optional(string)
    tags                    = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.dedicated_hosts : (
        can(regex("^[^_\\W][\\w-.]{0,78}[\\w]$", v.name))
      )
    ])
    error_message = "must match ^[^_\\W][\\w-.]{0,78}[\\w]$"
  }
  validation {
    condition = alltrue([
      for k, v in var.dedicated_hosts : (
        can(regex("^(/[^/]+/[^/]+)+$", v.dedicated_host_group_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.dedicated_hosts : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.dedicated_hosts : (
        contains(["DADSv5-Type1", "DASv4-Type1", "DASv4-Type2", "DASv5-Type1", "DCSv2-Type1", "DDSv4-Type1", "DDSv4-Type2", "DDSv5-Type1", "DSv3-Type1", "DSv3-Type2", "DSv3-Type3", "DSv3-Type4", "DSv4-Type1", "DSv4-Type2", "DSv5-Type1", "EADSv5-Type1", "EASv4-Type1", "EASv4-Type2", "EASv5-Type1", "EDSv4-Type1", "EDSv4-Type2", "EDSv5-Type1", "ESv3-Type1", "ESv3-Type2", "ESv3-Type3", "ESv3-Type4", "ESv4-Type1", "ESv4-Type2", "ESv5-Type1", "FSv2-Type2", "FSv2-Type3", "FSv2-Type4", "FXmds-Type1", "LSv2-Type1", "LSv3-Type1", "MDMSv2MedMem-Type1", "MDSv2MedMem-Type1", "MMSv2MedMem-Type1", "MS-Type1", "MSm-Type1", "MSmv2-Type1", "MSv2-Type1", "MSv2MedMem-Type1", "NVASv4-Type1", "NVSv3-Type1"], v.sku_name)
      )
    ])
    error_message = "must be one of: \"DADSv5-Type1\", \"DASv4-Type1\", \"DASv4-Type2\", \"DASv5-Type1\", \"DCSv2-Type1\", \"DDSv4-Type1\", \"DDSv4-Type2\", \"DDSv5-Type1\", \"DSv3-Type1\", \"DSv3-Type2\", \"DSv3-Type3\", \"DSv3-Type4\", \"DSv4-Type1\", \"DSv4-Type2\", \"DSv5-Type1\", \"EADSv5-Type1\", \"EASv4-Type1\", \"EASv4-Type2\", \"EASv5-Type1\", \"EDSv4-Type1\", \"EDSv4-Type2\", \"EDSv5-Type1\", \"ESv3-Type1\", \"ESv3-Type2\", \"ESv3-Type3\", \"ESv3-Type4\", \"ESv4-Type1\", \"ESv4-Type2\", \"ESv5-Type1\", \"FSv2-Type2\", \"FSv2-Type3\", \"FSv2-Type4\", \"FXmds-Type1\", \"LSv2-Type1\", \"LSv3-Type1\", \"MDMSv2MedMem-Type1\", \"MDSv2MedMem-Type1\", \"MMSv2MedMem-Type1\", \"MS-Type1\", \"MSm-Type1\", \"MSmv2-Type1\", \"MSv2-Type1\", \"MSv2MedMem-Type1\", \"NVASv4-Type1\", \"NVSv3-Type1\""
  }
  validation {
    condition = alltrue([
      for k, v in var.dedicated_hosts : (
        v.license_type == null || (contains(["Windows_Server_Hybrid", "Windows_Server_Perpetual"], v.license_type))
      )
    ])
    error_message = "must be one of: \"Windows_Server_Hybrid\", \"Windows_Server_Perpetual\""
  }
  validation {
    condition = alltrue([
      for k, v in var.dedicated_hosts : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

