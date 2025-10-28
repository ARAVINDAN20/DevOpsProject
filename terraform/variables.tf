variable "resource_group_name" {
  description = "Resource Group Name"
  type        = string
  default     = "openwebui-devops-rg"
}

variable "location" {
  description = "Azure Region"
  type        = string
  default     = "Central India"
}

variable "vm_name" {
  description = "VM Name"
  type        = string
  default     = "openwebui-vm"
}

variable "admin_username" {
  description = "Admin Username"
  type        = string
  default     = "azureuser"
}

variable "groq_api_key" {
  description = "Groq API Key"
  type        = string
  sensitive   = true
}
