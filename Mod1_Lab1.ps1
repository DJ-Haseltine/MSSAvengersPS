#Environment Variables
$HostIPAddress = 172.16.0.26

#Task 2
Set-NetIPInterface -Dhcp Disabled
New-NetIPAddress -InterfaceIndex 6 -IPAddress $HostIPAddress -DefaultGateway 172.16.0.1 -PrefixLength 16
Set-DnsClientServerAddress -ServerAddresses 172.16.0.10
Rename-Computer -NewName LON-SVR6 -restart -force
Add-Computer -DomainName Contoso.com -Credential Contoso\Administrator -restart -force

#Task 3
Add-WindowsCapability -Online -Name OpenSSH.Server~~~~0.0.1.0 -Source D:\Sources\SxS -LimitAccess
Start-Service sshd 
Set-Service sshd -StartupType Automatic 
Start-Service sshd Set-Service sshd -StartupType Automatic Get-Service sshd
