output "website_url" {
  description = "URL do servidor web 'Hello World'"
  value       = "http://${aws_instance.web_server.public_ip}"
}