output "public_ip_address" {
  description = "Public IP of the VM"
  value       = azurerm_public_ip.main.ip_address
}

output "openwebui_url" {
  description = "OpenWebUI Access URL"
  value       = "http://${azurerm_public_ip.main.ip_address}:8080"
}

output "ssh_command" {
  description = "SSH Connection Command"
  value       = "ssh -i .ssh/azure_key ${var.admin_username}@${azurerm_public_ip.main.ip_address}"
}
