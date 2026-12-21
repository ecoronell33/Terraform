
output "AWStunnel1IP" {
  value = aws_vpn_connection.vpn_start.tunnel1_address
}

output "AWStunnel2P" {
  value = aws_vpn_connection.vpn_start.tunnel2_address
}
