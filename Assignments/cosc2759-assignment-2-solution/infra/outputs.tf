output "lb_endpoint" {
  value = aws_lb.notes_app.dns_name
}

output "web_public_ip" {
  value = aws_instance.web.public_ip
}

output "db_public_ip" {
  value = aws_instance.db.public_ip
}
