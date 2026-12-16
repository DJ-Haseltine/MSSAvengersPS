Set-NetIPInterface -Dhcp Disabled
New-NetIPAddress -InterfaceIndex 6 -IPAddress 172.16.0.26 -DefaultGateway 172.16.0.1 -PrefixLength 16
Set-DnsClientServerAddress -ServerAddresses 172.16.0.10
