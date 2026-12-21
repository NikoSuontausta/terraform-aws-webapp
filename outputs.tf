output "public_ip" {
  description = "EC2-palvelimen julkinen IP-osoite"
  value       = aws_instance.web.public_ip
}

output "app_url" {
  description = "Verkkosovelluksen URL-osoite"
  value       = "http://${aws_instance.web.public_ip}:${var.app_port}"
}
