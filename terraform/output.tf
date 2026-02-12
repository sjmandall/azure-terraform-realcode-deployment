output "website_url" {
  value = "http://${azurerm_public_ip.vm_ip.ip_address}"
}
