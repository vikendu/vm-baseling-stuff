#set dc ip as DNS
$adapter = Get-NetAdapter
Set-DnsClientServerAddress -InterfaceAlias $adapter.Name -ServerAddresses ("192.168.116.128")

Add-Computer `
    -DomainName "com.vikendu.com" `
    -Credential (Get-Credential) `
    -Restart


