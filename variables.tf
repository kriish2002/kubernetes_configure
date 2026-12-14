variable "resource_group_name" {
  description = "Name of the Azure resource group hosting AKS."
  type        = string

  validation {
    condition     = length(trimspace(var.resource_group_name)) > 0
    error_message = "resource_group_name must not be empty."
  }
}

variable "location" {
  description = "Azure region for the resource group and AKS cluster."
  type        = string

  validation {
    condition     = length(trimspace(var.location)) > 0
    error_message = "location must not be empty."
  }
}

variable "cluster_name" {
  description = "Name of the AKS cluster."
  type        = string

  validation {
    condition     = length(trimspace(var.cluster_name)) > 0
    error_message = "cluster_name must not be empty."
  }
}

variable "dns_prefix" {
  description = "DNS prefix used by the AKS cluster."
  type        = string

  validation {
    condition     = length(trimspace(var.dns_prefix)) > 0
    error_message = "dns_prefix must not be empty."
  }
}

variable "node_count" {
  description = "Initial number of nodes in the default node pool."
  type        = number

  validation {
    condition     = var.node_count >= 1 && var.node_count == floor(var.node_count)
    error_message = "node_count must be a positive whole number."
  }
}

variable "vm_size" {
  description = "Azure VM SKU used for default AKS nodes."
  type        = string

  validation {
    condition     = length(trimspace(var.vm_size)) > 0
    error_message = "vm_size must not be empty."
  }
}
