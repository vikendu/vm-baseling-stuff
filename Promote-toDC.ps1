Install-WindowsFeature -Name AD-Domain-Services -IncludeManagementTools

$securePassword = Read-Host -AsSecureString "Enter DSRM Password(Maintain GPO Complexity)"

Install-ADDSForest `
    -CreateDnsDelegation:$false `
    -DatabasePath "C:\Windows\NTDS" `
    -DomainMode "WinThreshold" `
    -DomainName "com.vikendu" `
    -DomainNetbiosName "VIKE" `
    -ForestMode "WinThreshold" `
    -InstallDns:$true `
    -LogPath "C:\Windows\NTDS" `
    -NoRebootOnCompletion:$false `
    -SysvolPath "C:\Windows\SYSVOL" `
    -Force `
    -SafeModeAdministratorPassword $securePassword