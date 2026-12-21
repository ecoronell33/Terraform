resource "aws_customer_gateway" "main" {
  bgp_asn    = 65000
  ip_address = "172.83.124.10"
  type       = "ipsec.1"

  tags = {
    Name = "cg-aws-azure"
  }
}


resource "aws_vpn_gateway" "vpn_gw" {
  vpc_id = aws_vpc.vpc_produccion.id

  tags = {
    Name = "vpg-aws-azure"
  }
}

resource "aws_vpn_connection" "vpn_start" {
  vpn_gateway_id        = aws_vpn_gateway.vpn_gw.id
  customer_gateway_id   = aws_customer_gateway.main.id
  type                  = "ipsec.1"
  static_routes_only    = true
  tunnel1_preshared_key = "ghfhv34423bxc"
  tunnel2_preshared_key = "i8wxO6VjOSy39"

  tags = {
    Name = "vpn-aws-azure"
  }
}


resource "aws_route_table" "azure_routes" {
  vpc_id = aws_vpc.vpc_produccion.id

  route {
    cidr_block = "192.168.1.0/24"
    gateway_id = aws_vpn_gateway.vpn_gw.id
  }

  route {
    ipv6_cidr_block        = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.outbound.id
  }

  tags = {
    Name = "RTB_Azure"
  }
}

resource "aws_route_table_association" "subnet_rtb" {
  subnet_id      = aws_subnet.main.id
  route_table_id = aws_route_table.azure_routes.id
}
